#!/usr/bin/env bash
# Install ProductivityBootstrapAI skills into one or more agents' skills folders.
#
#   scripts/install_skills.sh [--agent NAME]... [--scope user|project] [--project DIR]
#                             [--plugin NAME]... [--link] [--dry-run]
#
# Agents and where skills go (user scope / project scope):
#   claude   ~/.claude/skills        / DIR/.claude/skills
#   agents   ~/.agents/skills        / DIR/.agents/skills   (OpenAI Codex, Gemini CLI, GitHub Copilot)
#   codex    same as agents
#   gemini   ~/.gemini/skills        / DIR/.gemini/skills
#   copilot  ~/.copilot/skills       / DIR/.github/skills
#   kiro     ~/.kiro/skills          / DIR/.kiro/skills
#   all      claude + agents
# Default: --agent all --scope user, every plugin. --link symlinks instead of copying,
# so `git pull` updates installed skills. Works with macOS's bash 3.2.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
agents=(); plugins=(); scope=user; project="$PWD"; link=0; dry=0

usage() { sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --agent) agents+=("$2"); shift 2 ;;
    --plugin) plugins+=("$2"); shift 2 ;;
    --scope) scope="$2"; shift 2 ;;
    --project) project="$2"; shift 2 ;;
    --link) link=1; shift ;;
    --dry-run) dry=1; shift ;;
    -h|--help) usage 0 ;;
    *) echo "Unknown option: $1" >&2; usage 1 ;;
  esac
done
[ ${#agents[@]} -eq 0 ] && agents=(all)

dest_for() {
  local base
  if [ "$scope" = user ]; then base="$HOME"; else base="$project"; fi
  case "$1" in
    claude) echo "$base/.claude/skills" ;;
    agents|codex) echo "$base/.agents/skills" ;;
    gemini) echo "$base/.gemini/skills" ;;
    kiro) echo "$base/.kiro/skills" ;;
    copilot) if [ "$scope" = user ]; then echo "$base/.copilot/skills"; else echo "$base/.github/skills"; fi ;;
    *) echo "Unknown agent: $1 (use claude, agents, codex, gemini, copilot, kiro, all)" >&2; exit 1 ;;
  esac
}

targets=()
for a in "${agents[@]}"; do
  if [ "$a" = all ]; then targets+=("$(dest_for claude)" "$(dest_for agents)"); else targets+=("$(dest_for "$a")"); fi
done

count=0
for skill in "$root"/plugins/*/skills/*/; do
  skill="${skill%/}"
  plugin="$(basename "$(dirname "$(dirname "$skill")")")"
  if [ ${#plugins[@]} -gt 0 ]; then
    keep=0; for p in "${plugins[@]}"; do [ "$p" = "$plugin" ] && keep=1; done
    [ $keep -eq 0 ] && continue
  fi
  name="$(basename "$skill")"
  for t in "${targets[@]}"; do
    if [ -e "$t/$name" ] && [ ! -L "$t/$name" ]; then
      echo "skip $t/$name (exists and isn't ours; remove it to reinstall)"; continue
    fi
    if [ $dry -eq 1 ]; then echo "would install $name → $t"; continue; fi
    mkdir -p "$t"
    rm -f "$t/$name" 2>/dev/null || true
    if [ $link -eq 1 ]; then ln -s "$skill" "$t/$name"; else cp -R "$skill" "$t/$name"; fi
  done
  count=$((count + 1))
done
echo "✓ $count skills → ${targets[*]}"
