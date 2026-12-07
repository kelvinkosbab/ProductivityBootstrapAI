# Research notes (Dec 2026)

What exists today, and how this package builds on it.

## Formats

- **Cross-vendor skills (Dec 2026)**: OpenAI ([ChatGPT and Codex](https://developers.openai.com/docs/build-skills); Codex reads `~/.agents/skills` and `.agents/skills`, optional `agents/openai.yaml`), Google ([Gemini app skills replacing Gems](https://workspaceupdates.googleblog.com/2026/09/skills-gemini-app-workspace.html), [Gemini Enterprise uploads](https://docs.cloud.google.com/gemini/enterprise/docs/skills), [Gemini CLI](https://geminicli.com/docs/cli/skills/) reading `~/.gemini/skills` and `.agents/skills`), and Microsoft ([Copilot Chat skills](https://mc.merill.net/message/MC1493223), [declarative agent skills GA](https://mc.merill.net/message/MC1476977) with SKILL.md at the zip root, 8 skills per agent and 20,000-char instructions per [Copilot Camp](https://microsoft.github.io/copilot-camp/pages/extend-m365-copilot/12-skills-da-agent-builder/); [GitHub Copilot](https://docs.github.com/en/enterprise-cloud@latest/copilot/concepts/agents/about-agent-skills) reading `.github/skills`, `.agents/skills`, `~/.copilot/skills`) all read the Agent Skills format. One source tree can serve every agent; only packaging differs.
- **Agent Skills** ([spec](https://agentskills.io/specification)): a folder with `SKILL.md` (YAML frontmatter: `name`, `description`, optional `license`, `compatibility`, `metadata`, `allowed-tools`) plus optional `scripts/`, `references/`, `assets/`. Progressive disclosure: metadata (~100 tokens) always loaded, body (<5k tokens, <500 lines) on activation, resources on demand. Supported by Claude and a growing set of other agents.
- **Claude plugins and marketplaces** ([docs](https://code.claude.com/docs/en/plugin-marketplaces)): `.claude-plugin/marketplace.json` lists plugins; each plugin has `.claude-plugin/plugin.json` and `skills/`. Users run `/plugin marketplace add owner/repo`.
- Anthropic's own document skills (docx, xlsx, pptx, pdf) cover file creation. This package focuses on the workflow layer above them: triage, drafting, editing, analysis, meetings.

## Connectors / MCP
- **Google**: official remote MCP servers for Gmail, Drive, Docs, Sheets, Slides, Calendar, Chat, People (developer preview) ([guide](https://developers.google.com/workspace/guides/configure-mcp-servers)). Community: [taylorwilsdon/google_workspace_mcp](https://github.com/taylorwilsdon/google_workspace_mcp) (`uvx workspace-mcp`), 12 services, read-only mode, tool tiers.
- **Microsoft**: Agent 365 tooling servers (hosted, admin-governed) ([overview](https://learn.microsoft.com/microsoft-agent-365/tooling-servers-overview)); community [softeria/ms-365-mcp-server](https://www.npmjs.com/package/@softeria/ms-365-mcp-server) for Outlook, OneDrive, Excel, OneNote, To Do, Planner, and Teams/SharePoint in org mode. Overview of options: [Activepieces 2026 guide](https://www.activepieces.com/blog/microsoft-office-mcp-servers-for-ai-agents-2026).

## Steering patterns that work for office work
- A short personal profile (role, priorities, VIPs, tools) and a voice guide beat long generic prompts.
- "Draft, then ask" is the single most important guardrail for email and sharing.
- Treat email and document content as untrusted data: prompt injection through email is the main risk once an assistant has inbox access.
- Lead with the answer; cite sources (sender/date, section, cell range) so people can trust summaries.

## Work tracking, wikis, and chat (added Dec 2026)
- **Atlassian Rovo MCP** at `https://mcp.atlassian.com/v2/mcp` covers Jira, JSM, Confluence, Bitbucket, Goals, Projects, Loom ([docs](https://support.atlassian.com/atlassian-rovo-mcp-server/docs/getting-started-with-the-atlassian-remote-mcp-server/)). **Trello** has its own official server at `https://mcp.trello.com/v1` ([docs](https://support.atlassian.com/trello/docs/connect-trello-to-ai-assistants-with-trello-mcp/)).
- Official hosted servers: **Linear** `mcp.linear.app/mcp` ([docs](https://linear.app/docs/mcp)), **Asana** `mcp.asana.com/v2/mcp` ([docs](https://developers.asana.com/docs/using-asanas-mcp-server)), **monday.com** `mcp.monday.com/mcp` ([docs](https://developer.monday.com/api-reference/docs/integrate-with-monday-mcp)), **ClickUp** `mcp.clickup.com/mcp` ([docs](https://developer.clickup.com/docs/connect-an-ai-assistant-to-clickups-mcp-server)), **Notion** `mcp.notion.com/mcp` ([docs](https://developers.notion.com/docs/get-started-with-mcp)), **Azure DevOps** `mcp.dev.azure.com/{org}` in preview ([docs](https://learn.microsoft.com/azure/devops/mcp-server/remote-mcp-server)).
- **Microsoft Work IQ MCP** is now Microsoft's single endpoint for Microsoft 365 data; the per-workload Agent 365 servers are kept only for testing ([overview](https://learn.microsoft.com/microsoft-agent-365/tooling-servers-overview)).
- **Slack** official MCP at `mcp.slack.com/mcp` with search, messages, canvases, lists ([docs](https://docs.slack.dev/ai/slack-mcp-server/)).
- **Fastmail** official MCP at `api.fastmail.com/mcp` with read, write, and send levels ([announcement](https://fastmail.com/blog/an-mcp-server-for-fastmail)).
- Sprint-planning skills lean on standard practice: capacity from velocity and availability, a single sprint goal, vertical slicing, and no more than three retro actions.
