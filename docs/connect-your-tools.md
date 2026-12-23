# Connect your tools

Skills work without connectors on pasted text and uploaded files. Connecting your mail, docs, and calendar lets the assistant read and draft in place.

## Easiest first: built-in connectors

Most assistants now ship first-party connectors. Check these before installing anything:

- **Claude**: Settings → Connectors. Gmail, Google Calendar, and Google Drive connectors, plus Microsoft 365 for Team and Enterprise plans (availability varies by plan).
- **ChatGPT**: Settings → Connectors (Gmail, Google Drive, Outlook, SharePoint, and more, by plan).
- **Gemini**: Google Workspace extensions are built in for Workspace accounts.
- **Microsoft 365 Copilot**: already connected to your tenant's Outlook, Word, Excel, and Teams.
- **AWS Quick** (formerly Amazon Quick): Customize → Connectors (Gmail, Outlook, Google Drive, OneDrive, Slack, Teams, Jira, and more).

## When you need more: MCP servers

Each tool's best connection and recipe are listed in [supported-tools.md](supported-tools.md). Most vendors now host an official server you add by URL with an OAuth sign-in:

- **Claude apps**: Settings → Connectors → add from the directory, or Add custom connector with the recipe's URL.
- **Claude Code**: `claude mcp add --transport http <name> <url>`, then `/mcp` to sign in.
- **Other clients**: add the recipe's `config` block to the client's MCP settings.

## Safety

- Start read-only. Add write access when you use a skill that drafts or creates.
- Cloud accounts (AWS, Google Cloud): use a separate read-only role or profile. The cloud's own permissions are the real limit, not a setting in the assistant.
- Work accounts: check your organization's policy before connecting third-party apps.
- Never commit OAuth client secrets or tokens. `.gitignore` excludes the common file names.
