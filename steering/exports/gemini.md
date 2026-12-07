# Gemini

## Gemini app: a "Work profile" skill

Gemini's skills are replacing Gems. Create a skill named `work-profile` with this description:

> My role, priorities, writing voice, and rules for email, documents, and work tools. Use for any request about my email, docs, sheets, meetings, chat, or tickets.

Paste your filled-in `profile.md`, `voice.md`, and `steering/guardrails.md` as its instructions. Then add the task skills you use most (see [docs/agents/google.md](../../docs/agents/google.md)).

Still using a Gem? The same text works as Gem instructions until Gems are migrated to skills.

## Gemini CLI: `GEMINI.md`

Add the profile and guardrails to `~/.gemini/GEMINI.md` (personal) or a project's `GEMINI.md`, and install skills with `scripts/install_skills.sh --agent gemini`.
