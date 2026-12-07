# OpenAI: ChatGPT and Codex

Both use the Agent Skills format, so skills move between them unchanged. The build adds an optional `agents/openai.yaml` to each exported skill with a display name and short description for the ChatGPT desktop UI.

## ChatGPT

- Workspace owners: skills are off by default during the beta. Turn them on in workspace settings and set who can create and share under Permissions and Roles.
- Users: open Skills, upload `dist/zip/<skill>.zip` (or ask `@skill-creator` to import one), then **Install**. Share a skill with your workspace if settings allow.
- Skills bundled in plugins work in Chat and Work on web, desktop, and mobile.

## Codex (CLI, IDE extension, desktop app)

Codex reads skills from `~/.agents/skills` (personal) and `.agents/skills` in a repo (shared with the team):

```bash
scripts/install_skills.sh --agent codex --link                 # personal
scripts/install_skills.sh --agent codex --scope project --project .   # this repo
```

Invoke explicitly with `$inbox-triage`, or let Codex pick by description. Disable one with a `[[skills.config]]` entry in `~/.codex/config.toml`.

## Steering

- ChatGPT: Settings → Personalization → Custom instructions, using [`steering/exports/chatgpt-custom-instructions.md`](../../steering/exports/chatgpt-custom-instructions.md). For a team, put it in a Project's instructions.
- Codex: add the profile and guardrails to `~/.codex/AGENTS.md` or the repo's `AGENTS.md`.

## Connectors

ChatGPT: Settings → Connectors (Gmail, Google Drive, Outlook, SharePoint, and others by plan), or add an MCP server from `mcp-recipes/` where custom connectors are allowed. Codex: add servers in `~/.codex/config.toml` under `[mcp_servers.<name>]` with the recipe's `url` or `command`.
