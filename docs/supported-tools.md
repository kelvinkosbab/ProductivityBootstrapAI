# Supported tools

Every skill works on pasted text and uploaded files. Connecting a tool lets the assistant read and draft in place. Prefer the vendor's official connector; use a community server only when there isn't one.

## Email and calendar

| Tool | Best connection | Recipe |
|---|---|---|
| Gmail, Google Calendar | Claude's Gmail / Calendar connectors; Google's official MCP servers (developer preview) | [`google-workspace-official`](../mcp-recipes/google-workspace-official.json), [`google-workspace-community`](../mcp-recipes/google-workspace-community.json) |
| Outlook mail and calendar | Claude's Microsoft 365 connector (Team/Enterprise); Microsoft Work IQ MCP (tenant-managed); community Graph server | [`microsoft-work-iq`](../mcp-recipes/microsoft-work-iq.json), [`microsoft-365-softeria`](../mcp-recipes/microsoft-365-softeria.json) |
| Amazon WorkMail | No connector; the service ends March 31, 2027 | see [`workmail-migration-planner`](../plugins/amazon-pro/skills/workmail-migration-planner/SKILL.md) |
| Fastmail | Official Fastmail MCP | [`fastmail`](../mcp-recipes/fastmail.json) |
| Superhuman | Official Superhuman Mail MCP (Business or Enterprise plan) | [`superhuman`](../mcp-recipes/superhuman.json) |
| Zoho Mail | Official Zoho MCP | [`zoho-mail`](../mcp-recipes/zoho-mail.json) |
| Spark | Spark Desktop's built-in MCP server | [`spark-mail`](../mcp-recipes/spark-mail.json) |
| Apple Mail (Mac), including iCloud and Yahoo accounts set up in it | Community server on your Mac | [`apple-mail`](../mcp-recipes/apple-mail.json) |
| Thunderbird, with any account set up in it | Community add-on | [`thunderbird`](../mcp-recipes/thunderbird.json) |
| iCloud, Yahoo, Proton Mail | Use the account's provider connector, a local IMAP MCP server (Proton via Bridge), or paste/export | see [email-clients reference](../plugins/email-pro/skills/inbox-triage/references/email-clients.md) |

## Shared team inboxes

Use [`shared-inbox-manager`](../plugins/email-pro/skills/shared-inbox-manager/SKILL.md) with any of these, or a pasted list.

| Tool | Best connection | Recipe |
|---|---|---|
| Front | Official Front MCP | [`front`](../mcp-recipes/front.json) |
| Missive | Official Missive MCP (Productive or Business plan) | [`missive`](../mcp-recipes/missive.json) |
| Help Scout | Official Help Scout MCP (read-only for new connections) | [`help-scout`](../mcp-recipes/help-scout.json) |
| Spark shared inboxes | Spark Desktop's built-in MCP server | [`spark-mail`](../mcp-recipes/spark-mail.json) |

## Documents, slides, and wikis

| Tool | Best connection | Recipe |
|---|---|---|
| Google Docs, Sheets, Slides, Drive | Claude's Google Drive connector; Google's official MCP servers | `google-workspace-*` |
| Word, Excel, PowerPoint, OneDrive, SharePoint | Claude's Microsoft 365 connector; Work IQ MCP; local docx/xlsx/pptx skills for files | `microsoft-work-iq`, `microsoft-365-softeria` |
| Confluence | Atlassian Rovo MCP | [`atlassian-rovo`](../mcp-recipes/atlassian-rovo.json) |
| AWS Quick documents and spaces, including Quick Docs (preview) | Quick's MCP server (preview; AWS documents Kiro CLI only) | [`aws-quick`](../mcp-recipes/aws-quick.json) |
| Notion | Notion's hosted MCP | [`notion`](../mcp-recipes/notion.json) |

## Presentations

[`deck-builder`](../plugins/docs-pro/skills/deck-builder/SKILL.md) has a [guide to each slide app](../plugins/docs-pro/skills/deck-builder/references/slide-apps.md).

| Tool | Best connection | Recipe |
|---|---|---|
| PowerPoint | An add-in inside the app (Microsoft Copilot, [Claude](https://claude.com/docs/office-agents/powerpoint), or [ChatGPT](https://help.openai.com/en/articles/20001242-chatgpt-for-powerpoint)); Work IQ's Office document tools (preview); or a `.pptx` file | `microsoft-work-iq` |
| Google Slides | Google's official MCP server (developer preview; edits existing decks); or upload a `.pptx` | `google-workspace-official` |
| Keynote on Mac | Apple's built-in connection (beta; Creator Studio subscription and macOS 27); or a `.pptx` file | [`keynote`](../mcp-recipes/keynote.json) |
| Figma Slides | Official Figma MCP | [`figma`](../mcp-recipes/figma.json) |
| Gamma | Official Gamma MCP | [`gamma`](../mcp-recipes/gamma.json) |
| Pitch | Official Pitch MCP | [`pitch`](../mcp-recipes/pitch.json) |

## Design and whiteboards

| Tool | Best connection | Recipe |
|---|---|---|
| Figma, FigJam | Official Figma MCP | [`figma`](../mcp-recipes/figma.json) |
| Canva | Official Canva MCP | [`canva`](../mcp-recipes/canva.json) |
| Adobe Express, Photoshop, Illustrator, Firefly, Acrobat, and more | Adobe for creativity connector | [`adobe-creativity`](../mcp-recipes/adobe-creativity.json) |
| Miro | Official Miro MCP | [`miro`](../mcp-recipes/miro.json) |
| Sketch | Built into the Sketch Mac app | [`sketch`](../mcp-recipes/sketch.json) |
| Penpot | [Official Penpot MCP](https://github.com/penpot/penpot/tree/develop/mcp); needs some technical setup | — |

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

## Cloud: AWS and Google Cloud

| Tool | Best connection | Recipe |
|---|---|---|
| AWS (Athena, Redshift, CloudWatch, S3, and other services) | Amazon's hosted AWS MCP Server | [`aws-mcp-server`](../mcp-recipes/aws-mcp-server.json) |
| AWS costs and budgets | Amazon's Billing and Cost Management MCP server | [`aws-billing-cost-management`](../mcp-recipes/aws-billing-cost-management.json) |
| BigQuery, Cloud Logging, Monitoring, Storage, and cost reports | Google Cloud's hosted MCP servers, one per product | [`google-cloud`](../mcp-recipes/google-cloud.json) |
| Everything else in Google Cloud | Google Cloud CLI MCP server (preview; can change resources) | [`google-cloud-cli`](../mcp-recipes/google-cloud-cli.json) |

For building software in the cloud, use the vendors' own skills: [Agent Toolkit for AWS](https://github.com/aws/agent-toolkit-for-aws) and [Google's skills](https://github.com/google/skills). The skills here cover the work around it: bills, data questions, incidents, and access.

Start with read-only access. [`cloud-connect-helper`](../plugins/cloud-pro/skills/cloud-connect-helper/SKILL.md) walks through it.

Endpoints and availability change often. Each recipe links to the vendor's page; check it before rolling out to a team.
