---
name: ticket-writer
description: Turns a bug report, customer email, Slack thread, meeting note, or rough idea into a well-formed ticket (story, bug, task, or epic) with a clear title, context, acceptance criteria, and labels, ready for Jira, Linear, Azure DevOps Boards, Asana, Trello, monday.com, ClickUp, or GitHub Issues. Checks for duplicates first. Use when the user asks to create, write, file, log, or open a ticket, issue, story, bug, or task, or to split an epic into stories.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Ticket writer

A good ticket lets someone who wasn't in the room start work without asking a question.

## 1. Identify the tracker and conventions

- Tracker from the user, `steering/profile.md`, or the connected tools (see `mcp-recipes/`). Field names differ by tool; map them with `references/tracker-fields.md`.
- Project or team key, issue types, required fields, labels and components in use. With a connector, read 3 to 5 recent tickets in the same project and match their style.

## 2. Check for duplicates

With a connector, search open tickets for the key nouns of the request (see `tracker-query-helper`). If a likely duplicate exists, show it and ask whether to comment on it instead.

## 3. Pick the type and write it

Use the templates in `references/ticket-templates.md`:

- **Bug**: steps to reproduce, expected vs actual, environment, frequency, impact, evidence (screenshots, logs, links).
- **Story**: "As a <user>, I want <capability> so that <outcome>", context, acceptance criteria in Given/When/Then or a checklist, out of scope.
- **Task**: what done looks like, in one or two lines, plus a checklist.
- **Epic**: goal, success measure, scope, and a list of child stories, each small enough for one sprint.

Rules:
- **Title**: under 80 characters, specific, starts with the area: "Checkout: Apple Pay button missing on iPad Safari".
- **Acceptance criteria** are testable. No "works well" or "is fast"; say "loads in under 2 seconds on 4G".
- Keep the source: link the email, thread, or doc it came from. Strip personal data from customers unless the team's process requires it.
- Never invent severity, estimates, or due dates. Suggest them as `[suggested: P2, 3 points]` for the user to confirm.

## 4. Create (with approval)

Show the draft. Create it only after the user says so, in the project they confirm, assigned only to whom they name. With no connector, return the ticket in Markdown that pastes cleanly into the tracker (Jira and Azure DevOps accept Markdown in new editors; otherwise use the plain-text version).

## Splitting an epic

Slice vertically (each story delivers something a user can see), not by layer (no "backend story" and "frontend story" unless the team works that way). Aim for stories of 1 to 3 days. List what's deliberately left for later.
