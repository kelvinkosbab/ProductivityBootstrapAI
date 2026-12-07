# Connect your tools

Skills work without connectors on pasted text and uploaded files. Connecting your mail, docs, and calendar lets the assistant read and draft in place.

## Easiest first: built-in connectors

Most assistants now ship first-party connectors. Check these before installing anything:

- **Claude**: Settings → Connectors. Gmail, Google Calendar, and Google Drive connectors, plus Microsoft 365 for Team and Enterprise plans (availability varies by plan).
- **ChatGPT**: Settings → Connectors (Gmail, Google Drive, Outlook, SharePoint, and more, by plan).
- **Gemini**: Google Workspace extensions are built in for Workspace accounts.
- **Microsoft 365 Copilot**: already connected to your tenant's Outlook, Word, Excel, and Teams.

## When you need more: MCP servers

| You use | Recipe | Notes |
|---|---|---|
| Google Workspace, and can join Google's developer preview | [`google-workspace-official`](../mcp-recipes/google-workspace-official.json) | Hosted by Google, one server per product |
| Google Workspace, any account | [`google-workspace-community`](../mcp-recipes/google-workspace-community.json) | Local, one server for everything, `--read-only` mode |
| Microsoft 365, personal or small team | [`microsoft-365-softeria`](../mcp-recipes/microsoft-365-softeria.json) | Local, device-code sign-in |
| Microsoft 365, IT-managed | [`microsoft-agent-365`](../mcp-recipes/microsoft-agent-365.json) | Hosted by Microsoft, admin-governed |

## Safety

- Start read-only. Add write access when you use a skill that drafts or creates.
- Work accounts: check your organization's policy before connecting third-party apps.
- Never commit OAuth client secrets or tokens. `.gitignore` excludes the common file names.
