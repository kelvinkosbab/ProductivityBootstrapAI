---
name: weekly-status-report
description: Writes a weekly status update or progress report from the user's sent email, calendar, edited docs, and notes, organized as done, in progress, next, risks, and asks, at the right altitude for a manager, team, or stakeholders. Use when the user asks to write a status update, weekly report, progress report, update for their boss, snippets, or "what did I do this week".
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Weekly status report

## Gather (default window: the last 7 days)

With connectors: sent email, meetings attended, docs and sheets the user created or edited, completed tasks. Without them: ask the user for a quick brain dump and work from that. Read `steering/profile.md` for their projects and who the report goes to.

## Write

Group by project or goal, not by day. Use this skeleton:

```
Week of Dec 1 · <Name>

Highlights
- Shipped the Q1 hiring plan; approved by Jen (Thu)

Done
- ...
In progress
- Vendor comparison: 70%, due Dec 12
Next week
- ...
Risks / blockers
- Legal review of launch copy has no date; could slip Jan 14 launch
Asks
- Marco: usage data by Wed
```

- **Altitude**: for a manager or execs, outcomes and decisions, 5 to 8 bullets total. For the team, more detail is fine.
- Quantify where the source supports it; never inflate.
- Every bullet must trace to something real in the sources or the user's notes. Leave out meetings that produced nothing.
- Use the user's voice (`steering/voice.md`).

## Deliver

In chat, ready to paste into email, Slack, Teams, or a doc. With a connector, offer to save as an email draft or append to a running status doc; never send without approval.
