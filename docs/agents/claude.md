# Claude

## Claude Code and Claude desktop (Cowork)

```bash
/plugin marketplace add kelvinkosbab/ProductivityBootstrapAI
/plugin install email-pro@productivity-bootstrap-ai
```

Repeat for `docs-pro`, `sheets-pro`, `meetings-pro`, `work-tracking-pro`, `chat-pro`, `design-pro`, `cloud-pro`, and `amazon-pro`. Or copy skills directly: `scripts/install_skills.sh --agent claude`.

## Claude.ai (web, desktop, mobile)

Settings → Capabilities → Skills → Upload, and pick `dist/zip/<skill>.zip`. Team and Enterprise owners can provision skills for everyone.

## Steering

Paste your filled-in `profile.md`, `voice.md`, and `steering/guardrails.md` into a Project's instructions, or into Settings → Profile. In Claude Code, add them to `~/.claude/CLAUDE.md`.

## Connectors

Settings → Connectors: Gmail, Google Calendar, Google Drive, Microsoft 365, Atlassian, Linear, Asana, Notion, Slack, and more from the directory, or add any recipe in `mcp-recipes/` as a custom connector.
