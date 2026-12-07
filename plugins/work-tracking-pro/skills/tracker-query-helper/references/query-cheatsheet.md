# Query cheatsheet

## Jira (JQL)
| Need | JQL |
|---|---|
| My open work | `assignee = currentUser() AND statusCategory != Done` |
| Current sprint | `sprint in openSprints() AND project = PAY` |
| Overdue | `duedate < now() AND statusCategory != Done` |
| Changed this week | `updated >= startOfWeek()` |
| Created in last 7 days | `created >= -7d` |
| Moved to Done in sprint | `status changed to Done during (startOfWeek(), now())` |
| Unestimated stories | `issuetype = Story AND "Story Points" is EMPTY` |
| Blocked | `issueLinkType = "is blocked by" AND statusCategory != Done` |
| Text search | `text ~ "apple pay"` |

## Confluence (CQL)
`type = page AND space = ENG AND title ~ "retro" AND lastmodified > now("-30d")`

## Azure DevOps (WIQL)
```
SELECT [System.Id], [System.Title], [System.State]
FROM WorkItems
WHERE [System.TeamProject] = @project
  AND [System.WorkItemType] = 'Bug'
  AND [System.State] <> 'Closed'
  AND [System.IterationPath] = @CurrentIteration
  AND [System.AssignedTo] = @Me
```
In the web UI, the same conditions go in Boards → Queries.

## Linear
Filters in the UI or the `/` command: `assignee: me`, `status: started`, `cycle: current`, `priority: urgent`, `label: bug`, `updated: last 7 days`. Save as a custom view.

## GitHub issues
`is:issue is:open assignee:@me label:bug sort:created-asc` · `milestone:"Sprint 42"` · `no:assignee`

## Asana
Advanced search: assignee, projects, sections, due date, completion status, custom fields; save as a report.

## ClickUp / monday.com / Trello
Filters on list or board views: assignee, status, due date, priority, tags/labels. Save as a view (ClickUp, monday) or use board filters and Butler (Trello).
