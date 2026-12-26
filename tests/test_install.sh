#!/usr/bin/env bash
# Exercise scripts/install_skills.sh against a throwaway HOME. Runs on Linux and macOS.
# Set TEST_BASH=/bin/bash on macOS to run the installer under the system bash 3.2.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
expected="$(find "$root/plugins" -path '*/skills/*/SKILL.md' | wc -l | tr -d ' ')"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
pass=0
sh_bin="${TEST_BASH:-bash}"
run_installer() { "$sh_bin" "$root/scripts/install_skills.sh" "$@"; }

check() { # description, command...
  local desc="$1"; shift
  if "$@"; then pass=$((pass + 1)); echo "✓ $desc"; else echo "✗ $desc"; exit 1; fi
}
count() { find "$1" -mindepth 1 -maxdepth 1 \( -type d -o -type l \) | wc -l | tr -d ' '; }

export HOME="$tmp/home"
mkdir -p "$HOME"

out="$(run_installer --dry-run)"
check "dry run writes nothing" test ! -e "$HOME/.claude"
check "dry run lists every skill twice" test "$(printf '%s\n' "$out" | grep -c '^would install')" -eq $((expected * 2))

run_installer >/dev/null
check "default installs $expected skills for Claude" test "$(count "$HOME/.claude/skills")" -eq "$expected"
check "default installs $expected skills to ~/.agents" test "$(count "$HOME/.agents/skills")" -eq "$expected"
check "copied skills contain SKILL.md" test -f "$HOME/.claude/skills/inbox-triage/SKILL.md"
check "copies are not links" test ! -L "$HOME/.claude/skills/inbox-triage"

run_installer >/dev/null
check "re-install skips existing copies" test "$(count "$HOME/.claude/skills")" -eq "$expected"

run_installer --agent gemini --agent copilot --link --plugin chat-pro >/dev/null
check "--plugin limits to one plugin" test "$(count "$HOME/.gemini/skills")" -eq 1
check "--link creates symlinks" test -L "$HOME/.copilot/skills/channel-catchup"

run_installer --agent kiro --plugin cloud-pro --plugin amazon-pro >/dev/null
check "--agent kiro installs both plugins to ~/.kiro" test "$(count "$HOME/.kiro/skills")" -eq 7

proj="$tmp/project"
mkdir -p "$proj"
run_installer --scope project --project "$proj" --agent copilot --agent codex >/dev/null
check "project scope uses .github/skills for Copilot" test "$(count "$proj/.github/skills")" -eq "$expected"
check "project scope uses .agents/skills for Codex" test "$(count "$proj/.agents/skills")" -eq "$expected"

if run_installer --agent nope >/dev/null 2>&1; then
  echo "✗ unknown agent should fail"; exit 1
else
  pass=$((pass + 1)); echo "✓ unknown agent fails"
fi

# Friendly errors
fails_with() { # text, installer options...
  local text="$1" out; shift
  if out="$(run_installer "$@" 2>&1)"; then return 1; fi
  case "$out" in *"$text"*) return 0 ;; *) echo "$out"; return 1 ;; esac
}
check "a missing value is explained" fails_with "--agent needs a value" --agent
check "an unknown plugin lists the choices" fails_with "Choose from: getting-started" --plugin nope
check "a wrong scope is explained" fails_with "must be user or project" --scope nope

# Guided setup, with made-up apps and typed answers. Only basic commands are on the PATH, so AI
# tools installed on the machine running the tests don't change the result.
export PBAI_APP_DIRS="$tmp/apps:$tmp/more apps"
mkdir -p "$tmp/apps/Claude.app" "$tmp/apps/Cursor.app" "$tmp/more apps/Slack.app"
sh_path="$(command -v "$sh_bin")"
guided() { # answers, home, options...
  local answers="$1" home="$2"; shift 2
  mkdir -p "$home"
  printf '%b' "$answers" | HOME="$home" PATH=/usr/bin:/bin "$sh_path" "$root/scripts/install_skills.sh" --guided "$@"
}
has() { case "$1" in *"$2"*) return 0 ;; *) echo "missing: $2"; return 1 ;; esac; }
skills_in() { find "$root"/plugins/"$1"/skills -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' '; }

out="$(HOME="$tmp/g0" PATH=/usr/bin:/bin "$sh_path" "$root/scripts/install_skills.sh" --check)"
check "--check finds AI apps" has "$out" "2. Cursor"
check "--check finds work apps in a folder with a space" has "$out" "Slack: Team chat"
check "--check writes nothing" test ! -e "$tmp/g0"

out="$(guided '\n\n\n' "$tmp/g1")"
check "guided setup suggests skills for installed apps" has "$out" "suggested because you have Slack"
check "Return adds suggested skills to Claude" test -d "$tmp/g1/.claude/skills/channel-catchup"
check "Return adds suggested skills to Cursor" test -d "$tmp/g1/.agents/skills/inbox-triage"
check "skills that aren't suggested are left out" test ! -e "$tmp/g1/.claude/skills/ticket-writer"
check "guided setup always adds the onboarding skill" test -d "$tmp/g1/.claude/skills/productivity-onboarding"

out="$(guided '\n\n\n' "$tmp/g1")"
check "running again shows what's already there" has "$out" "already added"
check "running again counts what each app has" has "$out" "1. Claude  (already has "
check "running again has nothing to add" has "$out" "nothing to add"

out="$(guided 'banana\n9\n1\n08, 1\nmaybe\nY\n' "$tmp/g2")"
check "unclear answers are asked again" has "$out" "I didn't understand that"
check "numbers pick the app and groups" test "$(count "$tmp/g2/.claude/skills")" -eq \
  $(($(skills_in email-pro) + $(skills_in cloud-pro) + 1))
check "apps that weren't picked are left alone" test ! -e "$tmp/g2/.agents"

for answers in 'q\n' '\nquit\n' '\n\nn\n' '\n'; do
  out="$(guided "$answers" "$tmp/g3")"
  check "stopping early changes nothing ($answers)" test ! -e "$tmp/g3/.claude" -a ! -e "$tmp/g3/.agents"
  check "stopping early says so ($answers)" has "$out" "Nothing was changed"
done

out="$(PBAI_APP_DIRS="$tmp/none" guided '' "$tmp/g4")"
check "no AI app explains what to do instead" has "$out" "START-HERE.md"

mkdir -p "$tmp/g5/.claude/skills/inbox-triage" "$tmp/elsewhere"
echo mine >"$tmp/g5/.claude/skills/inbox-triage/SKILL.md"
ln -s "$tmp/elsewhere" "$tmp/g5/.claude/skills/doc-editor"
out="$(guided '1\n\n\n' "$tmp/g5")"
check "a changed skill is kept" grep -q mine "$tmp/g5/.claude/skills/inbox-triage/SKILL.md"
check "someone else's link is kept" test "$(readlink "$tmp/g5/.claude/skills/doc-editor")" = "$tmp/elsewhere"
check "kept skills are listed" has "$out" "I left these as they were"

guided '\n\n\n' "$tmp/g6" --dry-run >/dev/null
check "a guided practice run writes nothing" test ! -e "$tmp/g6/.claude"

for plugin in "$root"/plugins/*/; do
  plugin="$(basename "$plugin")"
  check "$plugin is in the installer" has "$(run_installer --dry-run --scope project --project "$tmp/p-$plugin" --plugin "$plugin")" "would install"
done

echo "✓ $pass install checks passed ($(uname -s), installer run with $("$sh_bin" --version | head -1))"
