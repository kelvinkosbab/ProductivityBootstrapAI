# Supported tools

Every skill works on pasted text and uploaded files. Connecting a tool lets the assistant read and draft in place. Prefer the vendor's official connector; use a community server only when there isn't one.

## Email and calendar

| Tool | Best connection | Recipe |
|---|---|---|
| Gmail, Google Calendar | Claude's Gmail / Calendar connectors; Google's official MCP servers (developer preview) | [`google-workspace-official`](../mcp-recipes/google-workspace-official.json), [`google-workspace-community`](../mcp-recipes/google-workspace-community.json) |
| Outlook mail and calendar | Claude's Microsoft 365 connector (Team/Enterprise); Microsoft Work IQ MCP (tenant-managed); community Graph server | [`microsoft-work-iq`](../mcp-recipes/microsoft-work-iq.json), [`microsoft-365-softeria`](../mcp-recipes/microsoft-365-softeria.json) |
| Fastmail | Official Fastmail MCP | [`fastmail`](../mcp-recipes/fastmail.json) |
| Apple Mail, iCloud, Yahoo, Proton Mail, Thunderbird | Use the account's provider connector, a local IMAP MCP server (Proton via Bridge), or paste/export | see [email-clients reference](../plugins/email-pro/skills/inbox-triage/references/email-clients.md) |

## Documents, slides, and wikis

| Tool | Best connection | Recipe |
|---|---|---|
| Google Docs, Sheets, Slides, Drive | Claude's Google Drive connector; Google's official MCP servers | `google-workspace-*` |
| Word, Excel, PowerPoint, OneDrive, SharePoint | Claude's Microsoft 365 connector; Work IQ MCP; local docx/xlsx/pptx skills for files | `microsoft-work-iq`, `microsoft-365-softeria` |
| Confluence | Atlassian Rovo MCP | [`atlassian-rovo`](../mcp-recipes/atlassian-rovo.json) |
| Notion | Notion's hosted MCP | [`notion`](../mcp-recipes/notion.json) |

## Work tracking and sprint planning

| Tool | Best connection | Recipe |
|---|---|---|
| Jira, Jira Service Management | Atlassian Rovo MCP | [`atlassian-rovo`](../mcp-recipes/atlassian-rovo.json) |
| Trello | Official Trello MCP | [`trello`](../mcp-recipes/trello.json) |
| Linear | Official Linear MCP | [`linear`](../mcp-recipes/linear.json) |
| Azure DevOps Boards | Microsoft's remote Azure DevOps MCP (preview) | [`azure-devops`](../mcp-recipes/azure-devops.json) |
| Asana | Asana MCP V2 | [`asana`](../mcp-recipes/asana.json) |
| monday.com | monday.com MCP | [`monday`](../mcp-recipes/monday.json) |
| ClickUp | ClickUp MCP | [`clickup`](../mcp-recipes/clickup.json) |
| GitHub Issues and Projects | GitHub's official MCP server or `gh` CLI | (see AppBootstrapAI's GitHub workflow skill) |
| Smartsheet, Wrike, Shortcut | Vendors publish official MCP servers; recipes on the roadmap | — |

## Team chat

| Tool | Best connection | Recipe |
|---|---|---|
| Slack | Slack's official MCP server / Claude's Slack connector | [`slack`](../mcp-recipes/slack.json) |
| Microsoft Teams | Claude's Microsoft 365 connector; Work IQ MCP | `microsoft-work-iq` |
| Google Chat | Google's official Chat MCP server | `google-workspace-official` |

Endpoints and availability change often. Each recipe links to the vendor's page; check it before rolling out to a team.
