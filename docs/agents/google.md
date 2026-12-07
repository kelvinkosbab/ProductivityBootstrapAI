# Google: Gemini app, Gemini Enterprise, Gemini CLI

## Gemini app (personal accounts and Google Workspace)

Gemini's skills use the same `SKILL.md` format and are replacing Gems (Gems become read-only no sooner than March 1, 2027 for business accounts, and are auto-migrated to draft skills).

1. In the Gemini app, create a new skill.
2. Paste the skill's `SKILL.md` body as its instructions, keeping the `name` and `description`. Add the files from `references/` as knowledge if the skill uses them.
3. In Google Workspace apps, the Docs skill builder lets you share a skill with your team. Skills don't sync between the Gemini app and Workspace apps, so add them in each place you use.

## Gemini Enterprise

Skills → add → **Upload skill** → choose `dist/zip/<skill>.zip`. Your admin must enable skills; Standard, Plus, and Pay-as-you-go editions support uploads. Limits: 100 files and 100 MB per zip.

## Gemini CLI

Gemini CLI reads `~/.gemini/skills` and `~/.agents/skills` (user) and `.gemini/skills` or `.agents/skills` (workspace):

```bash
scripts/install_skills.sh --agent gemini --link
# or one skill straight from GitHub:
gemini skills install https://github.com/kelvinkosbab/ProductivityBootstrapAI --path plugins/email-pro/skills/inbox-triage
```

Check with `gemini skills list`, or `/skills list` in a session.

## Steering

Use [`steering/exports/gemini.md`](../../steering/exports/gemini.md): a "Work profile" skill for the Gemini app, and `GEMINI.md` for Gemini CLI.

## Connectors

The Gemini app already reaches Gmail, Drive, Docs, Sheets, and Calendar for signed-in users. Gemini CLI and Gemini Enterprise can add MCP servers from `mcp-recipes/` (Gemini CLI: `mcpServers` in `~/.gemini/settings.json`).
