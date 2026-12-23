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

echo "✓ $pass install checks passed ($(uname -s), installer run with $("$sh_bin" --version | head -1))"
