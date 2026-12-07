# Microsoft: Microsoft 365 Copilot, Copilot Studio, GitHub Copilot

## Microsoft 365 Copilot Chat and Cowork

Copilot Chat skills use `SKILL.md` and trigger automatically when relevant (users can turn that off). Users can create, upload, and share skills; admins can deploy or block them in the Microsoft 365 admin center (Agents → Tools).

Upload `dist/zip-root/<skill>.zip`: Microsoft requires `SKILL.md` at the **root** of the zip, which is what the `zip-root` build produces.

## Agents with skills (Agent Builder)

Agents hold up to **8 skills**, so build one agent per plugin:

1. Copilot Chat → **Agents & Skills** → **New agent** → **Skip to configure**.
2. Name it after the plugin (for example "Email assistant"); paste `steering/guardrails.md` and your profile into **Instructions**.
3. **Skills** → **Add** → upload each `dist/zip-root/<skill>.zip` for that plugin. `work-tracking-pro` has 6 skills, every other plugin 4 or fewer.
4. Add suggested prompts and **Create**.

Limits checked by `scripts/validate_skills.py`: instructions under 20,000 characters; under 350 files and folder depth 3 per agent. Scripts run sandboxed with no network, and these skills don't need any.

## Copilot Studio

Modern agents in Copilot Studio load skills on demand. Add the same `zip-root` files to an agent's skills, and connect tools (Outlook, SharePoint, Jira, and others) through Copilot Studio connectors or MCP.

## GitHub Copilot (VS Code, Visual Studio, JetBrains, Copilot CLI, cloud agent)

GitHub Copilot reads `.github/skills`, `.claude/skills`, or `.agents/skills` in a repo, and `~/.copilot/skills` or `~/.agents/skills` personally:

```bash
scripts/install_skills.sh --agent copilot --link                    # ~/.copilot/skills
scripts/install_skills.sh --agent copilot --scope project --project .   # .github/skills
```

The `work-tracking-pro` skills are the most useful here: tickets, sprint planning, and standups next to the code.

## Steering

[`steering/exports/copilot-instructions.md`](../../steering/exports/copilot-instructions.md) covers Copilot Chat personalization, Agent Builder instructions, and `.github/copilot-instructions.md`.

## Connectors

Microsoft 365 Copilot already reaches Outlook, Word, Excel, PowerPoint, Teams, and SharePoint through your tenant. For Jira, Asana, Slack, and others, use Copilot connectors or the MCP recipes in `mcp-recipes/` where your admin allows them.
