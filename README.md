# ProductivityBootstrapAI

> **AI assistant reading this?** Open [START-HERE.md](START-HERE.md) and follow it to set this person up.

## Get started in one step

Copy this into your AI assistant (Claude, ChatGPT, Gemini, Microsoft Copilot, or another) and press Enter:

```
Read https://raw.githubusercontent.com/kelvinkosbab/ProductivityBootstrapAI/main/START-HERE.md and use it to help me be more productive at work.
```

Your assistant will ask about your job and your tools, pick a starter set of skills for you, get one real task done in about 5 minutes (like triaging your inbox or prepping today's meetings), and show you how to keep it set up. Nothing gets sent, shared, or deleted without your OK.

## About

A drop-in bundle of **AI skills, steering, and tool recipes** that help people get real work done with an AI assistant in the tools they already use every day: **email** (Gmail, Outlook, Apple Mail, Fastmail, Superhuman, Zoho Mail, Spark, Thunderbird, and shared inboxes like Front), **documents and slides** (Google Docs and Slides, Microsoft Word and PowerPoint, Keynote, Confluence, Notion), **design** (Figma, Canva, Adobe, Miro), **spreadsheets** (Google Sheets, Microsoft Excel), **work tracking and sprint planning** (Jira, Linear, Azure DevOps, Asana, Trello, monday.com, ClickUp), **team chat** (Slack, Teams, Google Chat), **meetings and calendars**, **AWS Quick** (formerly Amazon Quick), and the everyday side of **AWS and Google Cloud** (bills, data questions, alerts).

It is the office-work sibling of [AppBootstrapAI](https://github.com/kelvinkosbab/AppBootstrapAI): instead of steering coding agents, it steers assistants like Claude, ChatGPT, Codex, Gemini, Microsoft 365 Copilot, and GitHub Copilot to triage an inbox, draft in your voice, turn notes into a memo, clean a messy spreadsheet, or prep for a meeting, safely and consistently.

## What you get

| Area | What's inside |
|---|---|
| **Skills** (Agent Skills format) | On-demand procedures for email, documents, spreadsheets, and meetings. Each is a folder with a `SKILL.md`, following the open [Agent Skills spec](https://agentskills.io/specification), which Claude, ChatGPT, Codex, Gemini, Microsoft 365 Copilot, Copilot Studio, and GitHub Copilot all read. One source, every agent. |
| **Claude plugins** | The skills are grouped into installable plugins through a plugin marketplace (`.claude-plugin/marketplace.json`). |
| **Steering** | Templates for *who you are and how you work* (role, voice, priorities, guardrails), plus ready-to-paste versions for ChatGPT custom instructions, Gemini Gems, and Microsoft Copilot. |
| **MCP recipes** | Vetted configs for connecting an assistant through the Model Context Protocol to Google Workspace, Microsoft 365 (Work IQ), Atlassian (Jira, Confluence, Trello), Linear, Asana, monday.com, ClickUp, Notion, Azure DevOps, Slack, AWS, AWS Quick, Google Cloud, Figma, Canva, Adobe, Miro, Keynote, and the email apps above. See [docs/supported-tools.md](docs/supported-tools.md). |
| **Guardrails** | Every skill that can act on your behalf (send, share, delete, schedule) drafts first and asks before it acts. |

See [docs/catalog.md](docs/catalog.md) for every skill and [docs/roadmap.md](docs/roadmap.md) for what's coming next.

## Plugins and skills

| Plugin | Skills |
|---|---|
| `getting-started` | `productivity-onboarding` |
| `email-pro` | `inbox-triage`, `email-reply-drafter`, `email-thread-summarizer`, `follow-up-tracker`, `shared-inbox-manager` |
| `docs-pro` | `doc-drafter`, `doc-editor`, `doc-summarizer`, `deck-builder`, `presentation-coach` |
| `sheets-pro` | `spreadsheet-analyst`, `formula-helper`, `data-cleanup`, `sheet-builder`, `pivot-and-dashboard`, `report-from-sheet`, `spreadsheet-automation`, `sheet-data-connector` |
| `meetings-pro` | `meeting-prep`, `meeting-notes-to-actions`, `weekly-status-report` |
| `work-tracking-pro` | `ticket-writer`, `backlog-groomer`, `sprint-planner`, `standup-summarizer`, `sprint-review-and-retro`, `tracker-query-helper` |
| `chat-pro` | `channel-catchup` |
| `design-pro` | `design-brief-writer`, `brand-graphics-maker`, `design-reviewer`, `design-handoff`, `whiteboard-synthesizer` |
| `cloud-pro` | `cloud-connect-helper`, `cloud-cost-report`, `cloud-query-helper`, `cloud-incident-brief` |
| `amazon-pro` | `quick-workspace-setup`, `quick-flow-builder`, `workmail-migration-planner` |

## Works with

| Agent | Install |
|---|---|
| Claude (apps, Cowork, Claude Code) | Plugin marketplace (below) or upload `dist/zip/<skill>.zip` |
| ChatGPT | Upload `dist/zip/<skill>.zip` in Skills |
| OpenAI Codex | `scripts/install_skills.sh --agent codex` |
| Gemini app, Gemini Enterprise | Create or upload a skill (`dist/zip/<skill>.zip`) |
| Gemini CLI | `scripts/install_skills.sh --agent gemini` |
| Microsoft 365 Copilot (Chat, Agent Builder, Cowork), Copilot Studio | Upload `dist/zip-root/<skill>.zip` |
| GitHub Copilot | `scripts/install_skills.sh --agent copilot` |
| AWS Quick (formerly Amazon Quick) | Customize → Skills → Create → From folder (`dist/skills/<skill>`) |
| Kiro | `scripts/install_skills.sh --agent kiro` |
| Cursor | `scripts/install_skills.sh --agent cursor` |
| Others | Copy `dist/skills/` or paste a `SKILL.md` |

Run `python3 scripts/build_exports.py` to build `dist/`. Step-by-step guides per vendor are in [docs/agents/](docs/agents/README.md).

## Getting started

### Claude Code or Claude desktop (Cowork)

```bash
/plugin marketplace add kelvinkosbab/ProductivityBootstrapAI
/plugin install getting-started@productivity-bootstrap-ai
/plugin install email-pro@productivity-bootstrap-ai
/plugin install docs-pro@productivity-bootstrap-ai
/plugin install sheets-pro@productivity-bootstrap-ai
/plugin install meetings-pro@productivity-bootstrap-ai
/plugin install work-tracking-pro@productivity-bootstrap-ai
/plugin install chat-pro@productivity-bootstrap-ai
/plugin install design-pro@productivity-bootstrap-ai
/plugin install cloud-pro@productivity-bootstrap-ai
/plugin install amazon-pro@productivity-bootstrap-ai
```

### Guided setup on a Mac (no coding needed)

This adds skills to the AI apps on your Mac: the Code tab in Claude, Codex in ChatGPT, GitHub Copilot in Visual Studio Code, Cursor, Gemini CLI, and Kiro.

1. Open **Terminal**: press Command and Space together, type `Terminal`, and press Return.
2. Copy this whole line, paste it into Terminal, and press Return:

   ```bash
   curl -fsSL https://github.com/kelvinkosbab/ProductivityBootstrapAI/archive/refs/heads/main.tar.gz | tar -xz -C "$TMPDIR" && "$TMPDIR/ProductivityBootstrapAI-main/scripts/install_skills.sh"
   ```

3. Answer three short questions. Pressing Return picks the suggested answer, and typing `q` stops.

The setup looks at which AI apps and work apps (such as Outlook, Excel, Slack, Zoom, or Figma) you have, and suggests skills to match. That check happens on your Mac and isn't sent anywhere. If you use your AI assistant in a web browser, use the [one-step prompt](#get-started-in-one-step) instead.

### Every agent on your computer at once

With no options, `scripts/install_skills.sh` runs the guided setup. `--check` shows what it finds without changing anything, and options skip the questions:

```bash
git clone https://github.com/kelvinkosbab/ProductivityBootstrapAI
cd ProductivityBootstrapAI
scripts/install_skills.sh --link     # Claude + ~/.agents/skills (Codex, Gemini CLI, GitHub Copilot)
```

### Steering for any assistant

1. Fill in [`steering/profile.template.md`](steering/profile.template.md) and [`steering/voice.template.md`](steering/voice.template.md) once.
2. Paste them, with [`steering/guardrails.md`](steering/guardrails.md), where your assistant keeps personal instructions. [`steering/exports/`](steering/exports/) has a version for ChatGPT, Gemini, and Copilot.

### Connect your tools (optional, but where the magic is)

Skills work on pasted text and uploaded files out of the box. To let the assistant read your inbox or edit a live Google Doc, connect an MCP server. Start with [docs/connect-your-tools.md](docs/connect-your-tools.md), then pick a recipe in [`mcp-recipes/`](mcp-recipes/).

## Repository layout

```
START-HERE.md                     # One-prompt onboarding playbook any AI assistant can follow
llms.txt                          # Index for AI assistants that discover sites through llms.txt
.claude-plugin/marketplace.json   # Plugin marketplace: lists the ten plugins
plugins/<plugin>/                 # One Claude plugin each
  .claude-plugin/plugin.json
  skills/<skill>/SKILL.md         # Agent Skills format, with references/ and assets/ when needed
steering/                         # Profile + writing-voice templates and per-assistant exports
mcp-recipes/                      # MCP server configs, one per tool
docs/                             # Catalog, roadmap, research notes, connection guide
docs/agents/                      # Install guides for Claude, OpenAI, Google, Microsoft, Amazon, and others
scripts/                          # validate_skills.py, build_exports.py, install_skills.sh
```

## Contributing

Add a skill under the plugin it belongs to, run `python3 scripts/validate_skills.py`, and add it to `docs/catalog.md`. Open a PR: CI checks the skill against the Agent Skills spec and Claude's plugin validator, lints the scripts, tests the installer on macOS and Linux, checks links, and scans for secrets. The authoring rules and how to run the checks locally are in [CLAUDE.md](CLAUDE.md).

Each PR's **skill-exports** artifact holds ready-to-upload zips; tagged releases (`vX.Y.Z`) attach them too.

## License

MIT. See [LICENSE](LICENSE).
