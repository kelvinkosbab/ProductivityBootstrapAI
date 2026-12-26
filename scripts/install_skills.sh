#!/usr/bin/env bash
# Add ProductivityBootstrapAI skills to the AI apps on this computer.
#
#   scripts/install_skills.sh            Guided setup: finds your AI apps and asks a few questions
#   scripts/install_skills.sh --check    Only show which apps were found; changes nothing
#
# Or skip the questions by saying what you want:
#   scripts/install_skills.sh [--agent NAME]... [--scope user|project] [--project DIR]
#                             [--plugin NAME]... [--link] [--dry-run] [--guided]
#
# Agents and where skills go (user scope / project scope):
#   claude   ~/.claude/skills        / DIR/.claude/skills
#   agents   ~/.agents/skills        / DIR/.agents/skills   (OpenAI Codex, Gemini CLI, Cursor, GitHub Copilot)
#   codex    same as agents
#   cursor   same as agents
#   gemini   ~/.gemini/skills        / DIR/.gemini/skills
#   copilot  ~/.copilot/skills       / DIR/.github/skills
#   kiro     ~/.kiro/skills          / DIR/.kiro/skills
#   all      claude + agents
# With any option, or when no person is at the keyboard, there are no questions and the default
# is --agent all --scope user with every plugin. --guided asks the questions anyway.
# --link symlinks instead of copying, so `git pull` updates installed skills.
# Works with macOS's bash 3.2.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
agents=(); plugins=(); scope=user; project="$PWD"; link=0; dry=0; guided=0; check=0
# Where to look for apps, separated by colons. Tests point this at a throwaway folder.
app_dirs="${PBAI_APP_DIRS:-/Applications:$HOME/Applications}"
start_here=https://raw.githubusercontent.com/kelvinkosbab/ProductivityBootstrapAI/main/START-HERE.md
# Every plugin, in menu order. getting-started is always included, so it isn't listed.
menu=(email-pro docs-pro sheets-pro meetings-pro chat-pro work-tracking-pro design-pro cloud-pro amazon-pro)

bold=''; dim=''; green=''; reset=''
if [ -t 1 ] && [ -z "${NO_COLOR:-}" ] && [ "${TERM:-dumb}" != dumb ]; then
  bold=$'\033[1m'; dim=$'\033[2m'; green=$'\033[32m'; reset=$'\033[0m'
fi

usage() { sed -n '2,/^set -euo/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }
fail() { echo "Sorry, that didn't work: $1" >&2; exit 1; }
need_value() { [ $# -ge 2 ] && [ -n "$2" ] || fail "$1 needs a value after it. Run with --help to see the choices."; }

[ $# -eq 0 ] && [ -t 0 ] && [ -t 1 ] && guided=1

while [ $# -gt 0 ]; do
  case "$1" in
    --agent) need_value "$@"; agents+=("$2"); shift 2 ;;
    --plugin) need_value "$@"; plugins+=("$2"); shift 2 ;;
    --scope) need_value "$@"; scope="$2"; shift 2 ;;
    --project) need_value "$@"; project="$2"; shift 2 ;;
    --link) link=1; shift ;;
    --dry-run) dry=1; shift ;;
    --guided) guided=1; shift ;;
    --check) check=1; shift ;;
    -h|--help) usage 0 ;;
    *) echo "Unknown option: $1" >&2; usage 1 >&2 ;;
  esac
done

case "$scope" in user|project) ;; *) fail "--scope must be user or project, not \"$scope\"." ;; esac
if [ ${#plugins[@]} -gt 0 ]; then
  for p in "${plugins[@]}"; do
    [ -d "$root/plugins/$p/skills" ] || fail "there is no plugin called \"$p\". Choose from: getting-started ${menu[*]}"
  done
fi

dest_for() {
  local base
  if [ "$scope" = user ]; then base="$HOME"; else base="$project"; fi
  case "$1" in
    claude) echo "$base/.claude/skills" ;;
    agents|codex|cursor) echo "$base/.agents/skills" ;;
    gemini) echo "$base/.gemini/skills" ;;
    kiro) echo "$base/.kiro/skills" ;;
    copilot) if [ "$scope" = user ]; then echo "$base/.copilot/skills"; else echo "$base/.github/skills"; fi ;;
    *) fail "I don't know the AI app \"$1\". Choose from: claude, agents, codex, cursor, gemini, copilot, kiro, all" ;;
  esac
}

# ---- What's on this computer ------------------------------------------------

# has_app NAME...: true when one of these Mac apps is installed.
has_app() {
  local dir name IFS=:
  for dir in $app_dirs; do
    for name in "$@"; do [ -e "$dir/$name.app" ] && return 0; done
  done
  return 1
}
has_command() { command -v "$1" >/dev/null 2>&1; }

has_ai() {
  case "$1" in
    claude) has_command claude || [ -x "$HOME/.local/bin/claude" ] || has_app Claude ;;
    codex) has_command codex || [ -d "$HOME/.codex" ] || has_app Codex ChatGPT ;;
    gemini) has_command gemini ;;
    copilot) has_command copilot || has_command code || has_app "Visual Studio Code" ;;
    cursor) has_command cursor || has_app Cursor ;;
    kiro) has_command kiro || has_command kiro-cli || has_app Kiro ;;
  esac
}
ai_name() {
  case "$1" in
    claude) echo "Claude" ;;
    codex) echo "ChatGPT / Codex" ;;
    gemini) echo "Gemini CLI" ;;
    copilot) echo "GitHub Copilot (Visual Studio Code)" ;;
    cursor) echo "Cursor" ;;
    kiro) echo "Kiro" ;;
  esac
}
# Gemini CLI also reads ~/.agents/skills, so guided setup shares one copy with Codex and Cursor.
ai_dest() { if [ "$1" = gemini ]; then dest_for agents; else dest_for "$1"; fi; }

plugin_title() {
  case "$1" in
    getting-started) echo "Getting started" ;;
    email-pro) echo "Email" ;;
    docs-pro) echo "Documents and slides" ;;
    sheets-pro) echo "Spreadsheets" ;;
    meetings-pro) echo "Meetings" ;;
    chat-pro) echo "Team chat" ;;
    work-tracking-pro) echo "Projects and tasks" ;;
    design-pro) echo "Design" ;;
    cloud-pro) echo "Cloud costs and data" ;;
    amazon-pro) echo "AWS Quick and WorkMail" ;;
    *) echo "$1" ;;
  esac
}
plugin_blurb() {
  case "$1" in
    email-pro) echo "sort your inbox, draft replies, chase follow-ups" ;;
    docs-pro) echo "write, edit, and summarize; build presentations" ;;
    sheets-pro) echo "formulas, cleanup, charts, and reports" ;;
    meetings-pro) echo "prepare, turn notes into to-dos, weekly updates" ;;
    chat-pro) echo "catch up on Slack, Teams, or Google Chat" ;;
    work-tracking-pro) echo "tickets and planning in Jira, Asana, Trello..." ;;
    design-pro) echo "briefs, graphics, and design feedback" ;;
    cloud-pro) echo "for people who use AWS or Google Cloud" ;;
    amazon-pro) echo "for people whose company uses these" ;;
  esac
}
plugin_try() {
  case "$1" in
    email-pro) echo "Help me sort through my inbox" ;;
    docs-pro) echo "Turn these notes into a one-page summary" ;;
    sheets-pro) echo "Help me understand this spreadsheet" ;;
    meetings-pro) echo "Turn these meeting notes into action items" ;;
    chat-pro) echo "What did I miss in my team chat today?" ;;
    work-tracking-pro) echo "Turn these notes into tasks" ;;
    design-pro) echo "Give me feedback on this design" ;;
    cloud-pro) echo "Why did our cloud bill go up?" ;;
    amazon-pro) echo "Help me set up AWS Quick" ;;
  esac
}
# Name one installed app that makes this group useful, or print nothing.
plugin_app() {
  local a list=()
  case "$1" in
    email-pro) list=("Microsoft Outlook" Superhuman Spark "Spark Desktop" Thunderbird Missive Front) ;;
    docs-pro) list=("Microsoft Word" "Microsoft PowerPoint" Notion Pages Keynote) ;;
    sheets-pro) list=("Microsoft Excel" Numbers) ;;
    meetings-pro) list=(zoom.us "Microsoft Teams" Webex) ;;
    chat-pro) list=(Slack "Microsoft Teams") ;;
    work-tracking-pro) list=(Linear Asana ClickUp Trello monday.com) ;;
    design-pro) list=(Figma Canva Sketch Miro) ;;
    cloud-pro)
      if has_command aws; then echo "the AWS tools"; elif has_command gcloud; then echo "the Google Cloud tools"; fi
      return 0 ;;
    *) return 0 ;;
  esac
  for a in "${list[@]}"; do
    if has_app "$a"; then
      if [ "$a" = zoom.us ]; then echo Zoom; else echo "$a"; fi
      return 0
    fi
  done
}

# How many skills from plugin $1 (or every plugin, with '*') are already in folder $2.
count_present() {
  local s n=0
  # shellcheck disable=SC2086 # $1 may be a glob
  for s in "$root"/plugins/$1/skills/*/; do [ -e "$2/$(basename "$s")" ] && n=$((n + 1)); done
  echo "$n"
}
count_skills() {
  set -- "$root/plugins/$1"/skills/*/
  echo $#
}
plural() { if [ "$1" -eq 1 ]; then echo "$1 $2"; else echo "$1 $2s"; fi; }

found=()
find_ai() { local a; for a in claude codex gemini copilot cursor kiro; do if has_ai "$a"; then found+=("$a"); fi; done; }

show_ai() {
  local a n i=0
  for a in "${found[@]}"; do
    i=$((i + 1)); n="$(count_present '*' "$(ai_dest "$a")")"
    printf '  %s. %s' "$i" "$(ai_name "$a")"
    [ "$n" -gt 0 ] && printf '  %s(already has %s from here)%s' "$dim" "$(plural "$n" skill)" "$reset"
    echo
  done
}

no_ai_help() {
  cat <<TXT
  I didn't find an AI app I can set up on this computer.

  That's OK. If you use Claude, ChatGPT, Gemini, or Copilot in your web browser,
  paste this into a new chat and it will walk you through everything:

    Read $start_here and use it to help me be more productive at work.

  Or install the Claude app from https://claude.com/download and run this again.
TXT
}

if [ $check -eq 1 ]; then
  find_ai
  echo "AI apps on this computer:"
  if [ ${#found[@]} -gt 0 ]; then show_ai; else echo "  none that I can set up"; fi
  echo; echo "Work apps that go well with these skills:"
  any=0
  for p in "${menu[@]}"; do
    a="$(plugin_app "$p")"
    if [ -n "$a" ]; then any=1; echo "  $a: $(plugin_title "$p") ($p)"; fi
  done
  [ $any -eq 1 ] || echo "  none found (web apps like Gmail don't show up here)"
  echo; echo "Nothing was changed."
  exit 0
fi

# ---- Choosing what goes where -----------------------------------------------

# True when plugin $1 was asked for (no --plugin means every plugin).
wants() {
  local p
  [ ${#plugins[@]} -eq 0 ] && return 0
  for p in "${plugins[@]}"; do [ "$p" = "$1" ] && return 0; done
  return 1
}

targets=()
add_target() {
  local t
  for t in ${targets[@]+"${targets[@]}"}; do [ "$t" = "$1" ] && return 0; done
  targets+=("$1")
}
set_targets() {
  local a d
  for a in "${agents[@]}"; do
    if [ "$a" = all ]; then
      add_target "$(dest_for claude)"; add_target "$(dest_for agents)"
    else
      d="$(dest_for "$a")" || exit 1
      add_target "$d"
    fi
  done
}

# ---- Guided setup -----------------------------------------------------------

stopped() { echo; echo "Stopped. Nothing was changed. You can run this again any time."; exit 0; }
reply=''
ask() { # prompt; the answer lands in $reply, lowercase, with commas turned into spaces
  echo; printf '%s%s%s ' "$bold" "$1" "$reset"
  IFS= read -r reply || stopped
  reply="$(printf '%s' "$reply" | tr '[:upper:],' '[:lower:] ')"
  reply="${reply#"${reply%%[![:space:]]*}"}"; reply="${reply%"${reply##*[![:space:]]}"}"
  case "$reply" in q|quit|exit|cancel|stop) stopped ;; esac
}
# Turn "1 3" into picks=(1 3). Fails when an answer isn't a number from 1 to $1.
picks=()
read_picks() {
  local max="$1" w words
  picks=()
  IFS=' ' read -r -a words <<<"$reply" || true
  for w in ${words[@]+"${words[@]}"}; do
    case "$w" in *[!0-9]*|????*) return 1 ;; esac
    w=$((10#$w))
    if [ "$w" -lt 1 ] || [ "$w" -gt "$max" ]; then return 1; fi
    picks+=("$w")
  done
  [ ${#picks[@]} -gt 0 ]
}
step() { echo; echo "${bold}$1${reset}"; echo; }

chosen_ai=()
guide() {
  local a i n t app all_in mark suggested=() total list
  cat <<TXT

${bold}Welcome! Let's give your AI assistant some new work skills.${reset}

  A skill is a set of written instructions that teaches your AI app how to do
  a job well, like sorting an inbox or preparing for a meeting.

  This takes about a minute and has 3 short steps. It only adds files for your
  AI apps. It doesn't read your email or documents or change your other apps.

  ${dim}Not sure about a question? Press Return to use the suggested answer.
  To stop at any point, type q and press Return.${reset}
TXT

  step "Step 1 of 3: Your AI apps"
  if [ ${#agents[@]} -eq 0 ]; then
    find_ai
    if [ ${#found[@]} -eq 0 ]; then no_ai_help; echo; echo "Nothing was changed."; exit 0; fi
    echo "  I looked at the apps on this computer and found:"; echo
    show_ai
    if [ ${#found[@]} -eq 1 ]; then
      while :; do
        ask "Add skills to $(ai_name "${found[0]}")? Press Return for yes, or type n for no:"
        case "$reply" in ''|y|yes|1) chosen_ai=("${found[0]}"); break ;; n|no) stopped ;; esac
        echo "  Please press Return for yes, or type n for no."
      done
    else
      while :; do
        ask "Press Return to set up all of them, or type the numbers you want (like 1 2):"
        case "$reply" in
          ''|all|y|yes) chosen_ai=("${found[@]}"); break ;;
          n|no|none) stopped ;;
        esac
        if read_picks ${#found[@]}; then
          for i in "${picks[@]}"; do chosen_ai+=("${found[$((i - 1))]}"); done
          break
        fi
        echo "  I didn't understand that. Please use numbers from 1 to ${#found[@]}, with spaces between them."
      done
    fi
    for a in "${chosen_ai[@]}"; do
      if [ "$a" = gemini ]; then agents+=(agents); else agents+=("$a"); fi
    done
  else
    echo "  Using the apps you named: ${agents[*]}"
  fi
  set_targets

  step "Step 2 of 3: What would you like help with?"
  if [ ${#plugins[@]} -eq 0 ]; then
    i=0
    for a in "${menu[@]}"; do
      i=$((i + 1)); mark=' '; app="$(plugin_app "$a")"
      case "$a" in email-pro|docs-pro|meetings-pro) mark='*' ;; esac
      [ -n "$app" ] && mark='*'
      [ "$mark" = '*' ] && suggested+=("$a")
      all_in=1; n="$(count_skills "$a")"
      for t in "${targets[@]}"; do [ "$(count_present "$a" "$t")" -eq "$n" ] || all_in=0; done
      printf '  %s%s%s %s. %s%s%s: %s\n' "$green" "$mark" "$reset" "$i" "$bold" "$(plugin_title "$a")" "$reset" "$(plugin_blurb "$a")"
      if [ $all_in -eq 1 ]; then
        echo "       ${dim}already added${reset}"
      elif [ -n "$app" ]; then
        echo "       ${dim}suggested because you have $app${reset}"
      fi
    done
    echo; echo "  ${green}*${reset} = suggested for you. You can add more later by running this again."
    while :; do
      ask "Press Return for the suggested ones, type numbers (like 1 4), or type all:"
      case "$reply" in
        ''|y|yes) plugins=("${suggested[@]}"); break ;;
        all) plugins=("${menu[@]}"); break ;;
        n|no|none) stopped ;;
      esac
      if read_picks ${#menu[@]}; then
        for i in "${picks[@]}"; do plugins+=("${menu[$((i - 1))]}"); done
        break
      fi
      echo "  I didn't understand that. Please use numbers from 1 to ${#menu[@]}, with spaces between them."
    done
    plugins+=(getting-started)
  else
    echo "  Using the groups you named: ${plugins[*]}"
  fi

  step "Step 3 of 3: Check and go"
  total=0; list=''
  for a in "${menu[@]}" getting-started; do
    if wants "$a"; then
      total=$((total + $(count_skills "$a"))); list="$list${list:+, }$(plugin_title "$a")"
    fi
  done
  echo "  Skills:  $list ($total in all)"
  list=''; for a in ${chosen_ai[@]+"${chosen_ai[@]}"}; do list="$list${list:+, }$(ai_name "$a")"; done
  echo "  Add to:  ${list:-${agents[*]}}"
  echo; echo "  Anything of yours with the same name will be left as it is."
  while :; do
    ask "Ready? Press Return to add them, or type n to stop:"
    case "$reply" in ''|y|yes) break ;; n|no) stopped ;; esac
    echo "  Please press Return for yes, or type n for no."
  done
  echo
}

# ---- Install ----------------------------------------------------------------

added=0; kept=()
# Put one skill in one folder. Never replaces a real folder, or a link that isn't one of ours.
install_one() {
  local skill="$1" t="$2" name current
  name="$(basename "$skill")"
  if [ -L "$t/$name" ]; then
    current="$(readlink "$t/$name")"
    if [ "$current" = "$skill" ] && { [ $link -eq 1 ] || [ $guided -eq 1 ]; }; then return 0; fi
    case "$current" in
      */plugins/*/skills/"$name"|*/plugins/*/skills/"$name"/) ;;
      *) kept+=("$t/$name"); return 0 ;;
    esac
  elif [ -e "$t/$name" ]; then
    diff -rq -x .DS_Store "$skill" "$t/$name" >/dev/null 2>&1 || kept+=("$t/$name")
    return 0
  fi
  added=$((added + 1))
  if [ $dry -eq 1 ]; then
    [ $guided -eq 1 ] || echo "would install $name → $t"
    return 0
  fi
  mkdir -p "$t" 2>/dev/null || fail "I couldn't create the folder $t. Check that you're allowed to change it."
  [ ! -L "$t/$name" ] || rm -f "${t:?}/${name:?}"
  if [ $link -eq 1 ]; then ln -s "$skill" "$t/$name"; else cp -R "$skill" "$t/$name"; fi ||
    fail "I couldn't add $name to $t. Check that the disk isn't full and you're allowed to change that folder."
}

if [ $guided -eq 1 ]; then
  trap 'echo; echo "Stopped. You can run this again any time."; exit 130' INT
  guide
else
  [ ${#agents[@]} -eq 0 ] && agents=(all)
  set_targets
fi

count=0
for p in "${menu[@]}" getting-started; do
  wants "$p" || continue
  n=0
  for skill in "$root/plugins/$p"/skills/*/; do
    for t in "${targets[@]}"; do install_one "${skill%/}" "$t"; done
    n=$((n + 1))
  done
  count=$((count + n))
  [ $dry -eq 1 ] || echo "  ${green}✓${reset} $(plugin_title "$p"): $(plural "$n" skill)"
done

echo
if [ $dry -eq 1 ]; then
  echo "This was a practice run of $(plural "$count" skill). Nothing was changed."
elif [ $added -eq 0 ]; then
  echo "${bold}You're all set.${reset} These skills were already here, so there was nothing to add."
else
  echo "${bold}All done!${reset} $(plural "$count" skill) ready to use."
fi
if [ ${#kept[@]} -gt 0 ]; then
  echo; echo "I left these as they were, because yours are different (older, or changed by you):"
  for t in "${kept[@]}"; do echo "  $t"; done
  echo "To get the new version of one, move that folder somewhere else and run this again."
fi
[ $dry -eq 1 ] && exit 0

if [ $guided -eq 0 ]; then
  echo "Skills are in:"
  for t in "${targets[@]}"; do echo "  $t"; done
  exit 0
fi

echo; echo "${bold}What to do next${reset}"; echo
echo "  1. If your AI app is open, quit it and open it again."
echo "  2. Start a new chat and try typing one of these:"; echo
n=0
for p in "${menu[@]}"; do
  if [ $n -lt 3 ] && wants "$p"; then echo "       $(plugin_try "$p")"; n=$((n + 1)); fi
done
echo "       What else can you help me with at work?"

other_chats() { # app name, the part of the app where the skills work
  echo; echo "  In the $1 app, these skills work in ${bold}$2${reset}. To use them in regular chats"
  echo "  too, paste this into a chat:"; echo
  echo "       Read $start_here and help me add these skills."
}
for a in ${chosen_ai[@]+"${chosen_ai[@]}"}; do
  case "$a" in
    claude) if has_app Claude; then other_chats Claude "the Code tab"; fi ;;
    codex) if has_app ChatGPT; then other_chats ChatGPT Codex; fi ;;
  esac
done
# The README's one-line install unpacks into a temporary folder that the Mac clears by itself.
temporary=0
case "$root" in "${TMPDIR:-/tmp}"*) temporary=1 ;; esac
if [ $link -eq 0 ] && [ $temporary -eq 0 ]; then
  echo; echo "  ${dim}You can delete the folder you downloaded. Your AI apps have their own copy.${reset}"
fi
