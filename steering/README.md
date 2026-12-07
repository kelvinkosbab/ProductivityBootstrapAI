# Steering

Steering tells an assistant who you are and how you work, so every skill produces output that fits without you re-explaining.

1. Copy `profile.template.md` to `profile.md` and `voice.template.md` to `voice.md`, and fill them in (10 minutes). Keep both private: they describe you, your team, and your VIPs. `.gitignore` in your own fork should exclude them if the repo is public.
2. Where they go:
   - **Claude**: paste both into a Project's instructions, or into Settings → Profile (personal preferences). In Claude Code, put them in `~/.claude/CLAUDE.md`.
   - **ChatGPT**: use [`exports/chatgpt-custom-instructions.md`](exports/chatgpt-custom-instructions.md).
   - **Gemini** (app and CLI): use [`exports/gemini.md`](exports/gemini.md).
   - **Microsoft 365 Copilot, Agent Builder, GitHub Copilot**: use [`exports/copilot-instructions.md`](exports/copilot-instructions.md).
   - **Codex**: add them to `~/.codex/AGENTS.md`.
3. [`guardrails.md`](guardrails.md) is the shared safety baseline. Include it everywhere.
