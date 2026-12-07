# ProductivityBootstrapAI

A drop-in bundle of **AI skills, steering, and tool recipes** that help people get real work done with an AI assistant in the tools they already use every day: **email** (Gmail, Outlook, Fastmail, Apple Mail and more), **documents and slides** (Google Docs and Slides, Microsoft Word and PowerPoint, Confluence, Notion), **spreadsheets** (Google Sheets, Microsoft Excel), **work tracking and sprint planning** (Jira, Linear, Azure DevOps, Asana, Trello, monday.com, ClickUp), **team chat** (Slack, Teams, Google Chat), and **meetings and calendars**.

It is the office-work sibling of [AppBootstrapAI](https://github.com/kelvinkosbab/AppBootstrapAI): instead of steering coding agents, it steers assistants like Claude, ChatGPT, Gemini, and Copilot to triage an inbox, draft in your voice, turn notes into a memo, clean a messy spreadsheet, or prep for a meeting, safely and consistently.

## What you get

| Area | What's inside |
|---|---|
| **Skills** (Agent Skills format) | On-demand procedures for email, documents, spreadsheets, and meetings. Each is a folder with a `SKILL.md`, following the open [Agent Skills spec](https://agentskills.io/specification), so they work in Claude (apps, Cowork, Claude Code) and any other agent that reads the format. |
| **Claude plugins** | The skills are grouped into installable plugins through a plugin marketplace (`.claude-plugin/marketplace.json`). |
| **Steering** | Templates for *who you are and how you work* (role, voice, priorities, guardrails), plus ready-to-paste versions for ChatGPT custom instructions, Gemini Gems, and Microsoft Copilot. |
| **MCP recipes** | Vetted configs for connecting an assistant through the Model Context Protocol to Google Workspace, Microsoft 365 (Work IQ), Atlassian (Jira, Confluence, Trello), Linear, Asana, monday.com, ClickUp, Notion, Azure DevOps, Slack, and Fastmail. See [docs/supported-tools.md](docs/supported-tools.md). |
| **Guardrails** | Every skill that can act on your behalf (send, share, delete, schedule) drafts first and asks before it acts. |

See [docs/catalog.md](docs/catalog.md) for every skill and [docs/roadmap.md](docs/roadmap.md) for what's coming next.

## Plugins and skills

| Plugin | Skills |
|---|---|
| `email-pro` | `inbox-triage`, `email-reply-drafter`, `email-thread-summarizer`, `follow-up-tracker` |
| `docs-pro` | `doc-drafter`, `doc-editor`, `doc-summarizer`, `deck-builder` |
| `sheets-pro` | `spreadsheet-analyst`, `formula-helper`, `data-cleanup` |
| `meetings-pro` | `meeting-prep`, `meeting-notes-to-actions`, `weekly-status-report` |
| `work-tracking-pro` | `ticket-writer`, `backlog-groomer`, `sprint-planner`, `standup-summarizer`, `sprint-review-and-retro`, `tracker-query-helper` |
| `chat-pro` | `channel-catchup` |

## Getting started

### Claude Code or Claude desktop (Cowork)

```bash
/plugin marketplace add kelvinkosbab/ProductivityBootstrapAI
/plugin install email-pro@productivity-bootstrap-ai
/plugin install docs-pro@productivity-bootstrap-ai
/plugin install sheets-pro@productivity-bootstrap-ai
/plugin install meetings-pro@productivity-bootstrap-ai
/plugin install work-tracking-pro@productivity-bootstrap-ai
/plugin install chat-pro@productivity-bootstrap-ai
```

### Claude.ai (web, desktop, mobile)

Zip any skill folder (for example `plugins/email-pro/skills/inbox-triage/`) and upload it in **Settings → Capabilities → Skills**. `scripts/package_skills.sh` builds one zip per skill into `dist/`.

### Any other assistant

1. Fill in [`steering/profile.template.md`](steering/profile.template.md) once.
2. Paste the matching export from [`steering/exports/`](steering/exports/) into ChatGPT custom instructions, a Gemini Gem, or Copilot.
3. Skills are plain Markdown: you can paste a `SKILL.md` into a project's instructions when the assistant doesn't load skills natively.

### Connect your tools (optional, but where the magic is)

Skills work on pasted text and uploaded files out of the box. To let the assistant read your inbox or edit a live Google Doc, connect an MCP server. Start with [docs/connect-your-tools.md](docs/connect-your-tools.md), then pick a recipe in [`mcp-recipes/`](mcp-recipes/).

## Repository layout

```
.claude-plugin/marketplace.json   # Plugin marketplace: lists the six plugins
plugins/<plugin>/                 # One Claude plugin each
  .claude-plugin/plugin.json
  skills/<skill>/SKILL.md         # Agent Skills format, with references/ and assets/ when needed
steering/                         # Profile + writing-voice templates and per-assistant exports
mcp-recipes/                      # MCP server configs, one per tool
docs/                             # Catalog, roadmap, research notes, connection guide
scripts/                          # validate_skills.py, package_skills.sh
```

## Contributing

Add a skill under the plugin it belongs to, run `python3 scripts/validate_skills.py`, and add it to `docs/catalog.md`. The authoring rules are in [CLAUDE.md](CLAUDE.md).

## License

MIT. See [LICENSE](LICENSE).
