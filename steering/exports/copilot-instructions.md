# Microsoft Copilot

## Microsoft 365 Copilot Chat

Settings → Personalization / Custom instructions (availability depends on your tenant): paste a condensed `profile.md`, `voice.md`, and `steering/guardrails.md`. The ChatGPT export text works here too.

## Agent Builder agents

Paste the same text into the agent's **Instructions**, then add skills as described in [docs/agents/microsoft.md](../../docs/agents/microsoft.md). One agent per plugin keeps each under the 8-skill limit.

## GitHub Copilot

Put the guardrails (and any team process from your profile, such as sprint length and estimation) in `.github/copilot-instructions.md`, and install skills with `scripts/install_skills.sh --agent copilot`.

Copilot reaches your Outlook, Word, Excel, and Teams data through your organization's Microsoft Graph permissions; the guardrails still apply.
