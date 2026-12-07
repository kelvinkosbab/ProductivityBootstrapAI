---
name: tracker-query-helper
description: Writes and explains search queries and filters for work trackers, including Jira JQL, Azure DevOps WIQL and query editor, Linear filters, Confluence CQL, GitHub issue search, and Asana, ClickUp, and monday.com filters, for things like my open bugs, overdue items, what changed this sprint, or unassigned high-priority work. Use when the user asks for a JQL, a Jira or Azure DevOps query, a filter, a saved search, or how to find tickets matching some criteria.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Tracker query helper

1. Confirm the tracker, and Jira Cloud vs. Data Center if it matters (most JQL is the same).
2. Translate the request into fields: project, type, status category, assignee, dates, sprint, labels, priority.
3. Write the query using `references/query-cheatsheet.md`. Prefer status *categories* (`statusCategory != Done`) over named statuses, which differ by workflow.
4. Explain each clause in one short line, and say how to save it as a filter or board.
5. With a connector, run it read-only and show the count and the first few results so the user can check it's right.

Example:

```
project = PAY AND issuetype = Bug AND statusCategory != Done
AND priority in (Highest, High) AND assignee is EMPTY
ORDER BY created ASC
```
- Open, high-priority bugs in PAY with no owner, oldest first.

Never use a query to bulk-edit or delete. If the user wants a bulk change, show the matching items and hand off to the skill that owns the change with approval.
