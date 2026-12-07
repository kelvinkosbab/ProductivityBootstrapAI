---
name: sprint-review-and-retro
description: Prepares a sprint review (what shipped against the goal, demos, metrics, carry-over) and runs or summarizes a retrospective (what went well, what didn't, action items with owners), then writes both up for Confluence, Notion, Google Docs, or Word. Uses Jira, Linear, Azure DevOps, Asana, ClickUp, or monday.com data when connected. Use when the user asks for a sprint review, sprint report, demo agenda, retro, retrospective, or lessons learned.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Sprint review and retro

## Sprint review

1. Pull the sprint: goal, committed vs. completed items, items added mid-sprint, carry-over, and bugs opened and closed.
2. Write the report:

```
Sprint 42 review · Goal met: partly
Shipped (6 of 8 committed, 27 of 31 pts)
- Apple Pay button on checkout (PAY-210) · demo: Priya
- ...
Not finished → carry to Sprint 43: PAY-214 webhook retries (70%)
Added mid-sprint: PAY-251 prod bug (3 pts)
Metrics: velocity 27 (avg 38); 4 bugs closed, 2 opened
Next sprint focus: finish webhook retries; start wallet refunds
```

3. Draft a demo agenda: one slot per shipped item worth showing, who demos, 3 to 5 minutes each.

## Retrospective

- **Facilitating live**: offer a format from `references/retro-formats.md` that fits the mood and time. Collect input, group similar points into themes, and have the team vote on the top 2 or 3.
- **Summarizing notes or a board** (Miro, FigJam, Confluence whiteboard, Parabol, EasyRetro, a doc): group by theme, keep the team's words, and anonymize unless names were attached on purpose.
- **Action items**: no more than 3, each with an owner and a check-in date. Check whether last retro's actions were done and report that first.

## Write it up

Create a page from `references/retro-formats.md`'s write-up template in Confluence, Notion, Google Docs, or Word when a connector is available and the user approves the location. Otherwise return Markdown. Retros are often sensitive: don't post them to wider channels without asking.
