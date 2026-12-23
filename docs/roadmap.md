# Roadmap

Ranked by how much time each saves a typical knowledge worker, and how safely an assistant can do it today.

## Next skills
- **email-pro / `newsletter-digest`**: one weekly digest of newsletters and FYI mail, then bulk-archive on approval.
- **email-pro / `email-rules-builder`**: propose Gmail filters or Outlook rules from triage patterns.
- **email-pro / `out-of-office-catchup`**: a structured "while you were out" report across mail, docs, and calendar.
- **docs-pro / `doc-to-slides`**: turn a doc into a slide outline (Google Slides / PowerPoint).
- **docs-pro / `template-filler`**: fill a company template (offer letter, SOW, report) from a sheet row or notes, mail-merge style.
- **docs-pro / `doc-comment-resolver`**: work through open comments in a Google Doc or Word file and propose a reply or edit for each.
- **meetings-pro / `scheduling-assistant`**: find times across calendars and draft the invite or reply with options.
- **meetings-pro / `agenda-builder`**: build an agenda from open threads and last meeting's actions.
- **work-tracking-pro / `release-notes-writer`**: turn a sprint's done tickets into customer-facing and internal release notes.
- **work-tracking-pro / `roadmap-builder`**: quarter roadmap from epics, with a Confluence/Notion page and a slide.
- **work-tracking-pro / `incident-postmortem`**: timeline from chat and tickets, blameless write-up, follow-up tickets.
- **chat-pro / `announcement-writer`**: channel announcements and thread replies tuned for Slack and Teams.
- **cross-cutting / `daily-brief`**: morning brief combining inbox-triage, meeting-prep, and follow-up-tracker.

- **sheets-pro / `spreadsheet-models`**: forecasts, scenarios, and what-if tables (Goal Seek, data tables) with assumptions on their own tab.
- **amazon-pro**: Quick Sheets and Quick Slides guidance once their previews open (planned for January 2027), and wider use of Quick's MCP server when AWS documents clients beyond Kiro.
- **cloud-pro / `cloud-cleanup-list`**: idle resources with owners and estimated savings, as a review list.

## Packaging and tooling
- `install.sh` like AppBootstrapAI: write steering into Claude, ChatGPT export text, and a Cowork-ready folder in one step.
- Evals per skill: sample inboxes, docs, and sheets with expected outputs, run with skill-creator-style benchmarks.
- More MCP recipes: Smartsheet, Wrike, Shortcut, Zoom and Meet transcripts, Todoist, Airtable, Miro.
- Publish to the Anthropic plugin directory once the skills are stable.
