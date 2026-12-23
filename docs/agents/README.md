# Use these skills with any AI agent

Every skill here is a plain [Agent Skills](https://agentskills.io/specification) folder: a `SKILL.md` with `name` and `description`, plus optional `references/`. As of late 2026 Anthropic, OpenAI, Google, Microsoft, and Amazon all read this format, so the same skill works everywhere. Only the install step differs.

Build the upload files once:

```bash
python3 scripts/build_exports.py     # writes dist/
```

Or download them from the latest release: `https://github.com/kelvinkosbab/ProductivityBootstrapAI/releases/latest/download/<skill>.zip` (and `<skill>-m365.zip` for Microsoft 365 Copilot). Every PR's CI run also has a **skill-exports** artifact.

| Agent | How to install | Guide |
|---|---|---|
| **Claude** (claude.ai, desktop, Cowork, Claude Code) | Plugin marketplace, or upload `dist/zip/<skill>.zip` | [claude.md](claude.md) |
| **ChatGPT** (web, desktop, Work) | Upload `dist/zip/<skill>.zip` in Skills; workspace admins enable skills | [openai.md](openai.md) |
| **OpenAI Codex** (CLI, IDE, desktop) | `scripts/install_skills.sh --agent codex` → `~/.agents/skills` | [openai.md](openai.md) |
| **Gemini app** (personal and Workspace) | Create a skill and paste `SKILL.md`, or upload where offered | [google.md](google.md) |
| **Gemini Enterprise** | Skills → Upload skill → `dist/zip/<skill>.zip` | [google.md](google.md) |
| **Gemini CLI** | `scripts/install_skills.sh --agent gemini` or `gemini skills install` | [google.md](google.md) |
| **Microsoft 365 Copilot** (Chat, Agent Builder, Cowork) | Upload `dist/zip-root/<skill>.zip` (SKILL.md at the zip root) | [microsoft.md](microsoft.md) |
| **Copilot Studio** | Add skills to a modern agent | [microsoft.md](microsoft.md) |
| **GitHub Copilot** (VS Code, Visual Studio, JetBrains, CLI, cloud agent) | `scripts/install_skills.sh --agent copilot` | [microsoft.md](microsoft.md) |
| **AWS Quick** (formerly Amazon Quick) | Customize → Skills → Create → From folder → `dist/skills/<skill>` | [amazon.md](amazon.md) |
| **Kiro** | `scripts/install_skills.sh --agent kiro` | [amazon.md](amazon.md) |
| **Cursor, Windsurf, Cline, others** | Copy `dist/skills/` into the tool's skills or rules folder; or paste a `SKILL.md` | [other.md](other.md) |

## Install everything locally in one step

```bash
scripts/install_skills.sh --link                  # Claude + ~/.agents/skills (Codex, Gemini CLI, GitHub Copilot)
scripts/install_skills.sh --agent gemini --agent copilot --plugin work-tracking-pro
scripts/install_skills.sh --scope project --project ~/code/my-team-repo --agent agents
```

`--link` symlinks to this clone, so `git pull` updates every agent at once.

## Steering (who you are, how you write)

Fill in `steering/profile.template.md` and `steering/voice.template.md` once, then paste them where each agent keeps personal instructions. See [`steering/exports/`](../../steering/exports/).

## Connectors

Skills describe what to do; connectors give the agent access. Every major agent now speaks MCP, so the recipes in [`mcp-recipes/`](../../mcp-recipes/) work across them. Each vendor's built-in connectors are listed in [supported-tools.md](../supported-tools.md).

## Differences to know

| | Claude | ChatGPT / Codex | Gemini | Microsoft 365 Copilot |
|---|---|---|---|---|
| Zip layout | folder at top | folder at top | folder or root | **SKILL.md at root** |
| Limits | | | Enterprise: 100 files, 100 MB | 8 skills per agent, 20,000-char instructions, 350 files, depth 3, no network in scripts |
| Extra metadata | — | optional `agents/openai.yaml` (added by the build) | — | — |
| Admin switch | Team/Enterprise owners | Workspace owners (beta, off by default) | Workspace / Enterprise admins | Microsoft 365 admin center |

`scripts/validate_skills.py` enforces the strictest limits so every skill fits every agent.
