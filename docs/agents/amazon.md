# Amazon: AWS Quick and Kiro

## AWS Quick (formerly Amazon Quick)

Quick reads the same `SKILL.md` format as the other assistants ([AWS guide](https://docs.aws.amazon.com/quick/latest/userguide/skills-desktop.html)).

1. Run `python3 scripts/build_exports.py`, or download a skill's zip from the latest release and unzip it.
2. In Quick, open **Customize → Skills**, then **Create → From folder**, and pick the folder that has `SKILL.md` directly inside it (`dist/skills/<skill>`).
3. Review and save.

**Create → From file** also takes a `.md` or `.zip`. AWS doesn't document the zip layout; try `dist/zip-root/<skill>.zip` (the `-m365.zip` download), which has `SKILL.md` at the top like the folder option.

Good first skills: `quick-workspace-setup`, `inbox-triage`, `meeting-prep`.

### Connectors

Built-in connectors cover Gmail, Outlook, Google Drive, OneDrive, Slack, Teams, Jira, Asana, and many others: **Customize → Connectors**. On Quick Enterprise you can add a hosted server from [`mcp-recipes/`](../../mcp-recipes/): **Create → Cloud connector → Model Context Protocol (MCP)**. Servers that run on your computer (`command` in the recipe) don't work there.

Leave sending, sharing, and deleting on **ask each time**.

## Kiro

Kiro reads skills from `~/.kiro/skills` (all projects) and `.kiro/skills` (one project):

```bash
scripts/install_skills.sh --agent kiro --link
```

Or in Kiro: **Agent Steering & Skills → + → Import a skill**, with a skill folder's GitHub address. Kiro CLI 3.7.1 and later also reads `~/.agents/skills`.

Connectors go in `~/.kiro/settings/mcp.json`. For AWS itself, use the [`aws-mcp-server`](../../mcp-recipes/aws-mcp-server.json) recipe, or install Amazon's `aws-core` power.

## Steering

In Quick, ask it to save your filled-in [profile](../../steering/profile.template.md) and [voice](../../steering/voice.template.md) as a skill called "work-profile". In Kiro, put them in `~/.kiro/steering/`.
