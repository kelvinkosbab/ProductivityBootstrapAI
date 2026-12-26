# Other agents

Many tools now read Agent Skills folders. Copy `dist/skills/<skill>/` (or symlink from `plugins/*/skills/`) into the tool's skills folder:

| Tool | Where skills go |
|---|---|
| Cursor | `scripts/install_skills.sh --agent cursor` → `~/.agents/skills`, or `.cursor/skills/` or `.agents/skills/` in a project |
| Windsurf, Cline, Roo, Goose, OpenCode | `.agents/skills/` where supported; otherwise their rules folder |
| Any agent that reads `AGENTS.md` | Point it at this repo's [AGENTS.md](../../AGENTS.md); it explains how to find and follow skills |

Tools without skill support: paste the `SKILL.md` body into the tool's project or custom instructions. Keep to the 3 to 5 skills you use most, since every pasted skill uses context.

Verify each tool's current folder before relying on it; these change often.
