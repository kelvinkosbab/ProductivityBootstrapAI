# Changelog

## Unreleased

- `scripts/install_skills.sh` with no options is now a guided setup in plain language: it finds the AI apps on the computer, suggests skills based on the work apps installed, shows what's already added, and says what to do next. `--check` only shows what it finds, `--agent cursor` is new, and mistakes in options are explained. It no longer replaces a link that points somewhere else.

- Add `design-pro` (`design-brief-writer`, `brand-graphics-maker`, `design-reviewer`, `design-handoff`, `whiteboard-synthesizer`) and `presentation-coach` in `docs-pro`; `deck-builder` now covers each slide app and what breaks between them.
- Add recipes for Figma, Canva, Adobe for creativity, Miro, Gamma, Pitch, Keynote, and Sketch, and a design starter pack.

- Add `shared-inbox-manager` to `email-pro`, with recipes for Front, Missive, and Help Scout and a customer support starter pack.
- Add email recipes for Apple Mail, Superhuman, Zoho Mail, Spark, and Thunderbird.

- Add `cloud-pro` (`cloud-connect-helper`, `cloud-cost-report`, `cloud-query-helper`, `cloud-incident-brief`) for AWS and Google Cloud, and `amazon-pro` (`quick-workspace-setup`, `quick-flow-builder`, `workmail-migration-planner`) for AWS Quick, formerly Amazon Quick, and the WorkMail shutdown.
- Add MCP recipes for the AWS MCP Server, AWS Billing and Cost Management, AWS Quick, Google Cloud, and the Google Cloud CLI; install guide for AWS Quick and Kiro; `--agent kiro` in the installer; a cloud and data starter pack.

- `sheets-pro` adds `sheet-builder`, `pivot-and-dashboard`, `report-from-sheet`, `spreadsheet-automation` (Apps Script, Office Scripts with Power Automate, VBA, with tested snippets), and `sheet-data-connector` (IMPORTRANGE, Power Query, Connected Sheets, Jira Cloud for Sheets, add-ons). Starter packs updated.

- One-prompt onboarding: `START-HERE.md` playbook any assistant can follow, `llms.txt`, a copy-paste prompt at the top of the README, starter packs by role, and a `getting-started` plugin with a `productivity-onboarding` skill.
- Releases now attach one zip per skill (`<skill>.zip`, and `<skill>-m365.zip` for Microsoft 365 Copilot) so onboarding can link straight to downloads.

- CI on every PR: Agent Skills spec validation, `claude plugin validate`, ruff and shellcheck, Python 3.9 and 3.13, installer tests on Linux and macOS bash 3.2, offline link check, gitleaks; exports uploaded as an artifact. Weekly external link check, tag-triggered releases with export zips, Dependabot for actions and CI tools, all actions pinned by SHA.

- Support OpenAI (ChatGPT, Codex), Google (Gemini app, Gemini Enterprise, Gemini CLI), and Microsoft (Microsoft 365 Copilot, Copilot Studio, GitHub Copilot) alongside Claude: `scripts/build_exports.py` builds upload zips in both layouts plus `agents/openai.yaml`, `scripts/install_skills.sh` installs into each agent's skills folder, and `docs/agents/` has a guide per vendor.
- Replace `package_skills.sh` with `build_exports.py`; the validator now enforces Microsoft's 20,000-character limit.
- Steering exports updated: Gemini skills replace Gems; Copilot export covers Agent Builder and GitHub Copilot.

- Add `work-tracking-pro` (ticket writer, backlog groomer, sprint planner, standup summarizer, sprint review and retro, tracker query helper) and `chat-pro` (channel catch-up) plugins.
- Add `deck-builder` to `docs-pro`; `doc-drafter` now targets Confluence and Notion.
- Add an email-clients reference covering Gmail, Outlook, Apple Mail, Fastmail, Proton Mail, and others.
- Add MCP recipes for Atlassian Rovo (Jira, Confluence), Trello, Linear, Asana, monday.com, ClickUp, Notion, Azure DevOps, Slack, Fastmail, and Microsoft Work IQ (replacing the Agent 365 recipe), plus `docs/supported-tools.md`.

- Initial scaffold: Claude plugin marketplace with four plugins (email, documents, spreadsheets, meetings), steering templates for any assistant, MCP recipes for Google Workspace and Microsoft 365, and a skill validator.
