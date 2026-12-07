---
name: backlog-groomer
description: Reviews a backlog in Jira, Linear, Azure DevOps, Asana, Trello, ClickUp, monday.com, or a spreadsheet export and finds duplicates, stale items, tickets missing acceptance criteria or estimates, oversized stories, and items that should be closed, then proposes fixes and a priority order. Use when the user asks to groom, refine, clean up, triage, or prioritize the backlog, prep for backlog refinement, or asks what's ready for the next sprint.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Backlog groomer

Make the top of the backlog ready to plan and the bottom honest.

## Read

With a connector, pull open items in the project (see `tracker-query-helper` for the query), with type, status, priority, estimate, created and updated dates, labels, and description length. Without one, work from an export (CSV or Excel) the user uploads.

## Find

| Check | Rule of thumb |
|---|---|
| **Not ready** | missing acceptance criteria, estimate, or clear title; description under two lines |
| **Too big** | over 8 points or the team's split threshold; epics sitting in a sprint backlog |
| **Duplicates** | same nouns and intent in the title or description |
| **Stale** | not updated in 90+ days and not linked to a current goal |
| **Orphans** | no epic, parent, or label when the team uses them |
| **Blocked** | linked blocker still open, or "blocked" label with no note why |
| **Priority inflation** | more than about 20% of open items marked highest priority |

## Propose

1. **Ready list**: the top items that meet the team's definition of ready, in proposed order. Explain the order with the user's stated priorities (value, deadline, risk, dependencies). Offer a simple scoring model such as RICE or WSJF only if the team asks for one.
2. **Fixes per item**: draft acceptance criteria (`ticket-writer`), suggested splits, suggested estimates marked `[suggested]`.
3. **Close candidates**: stale items and duplicates, each with a one-line reason and a draft closing comment.

## Apply (with approval only)

Change only what the user approves, item by item or as an approved batch. Prefer commenting and labeling (`needs-refinement`) over editing someone else's description. Never bulk-close without an explicit "close these N". Report what changed with links.
