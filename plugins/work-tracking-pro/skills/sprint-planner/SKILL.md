---
name: sprint-planner
description: Plans a sprint or cycle from the backlog using the team's capacity, past velocity, priorities, and dependencies, then proposes a sprint goal and a committed set of tickets with risks called out. Works with Jira, Linear cycles, Azure DevOps iterations, ClickUp or monday.com sprints, Asana, Trello, or an exported backlog spreadsheet. Use when the user asks to plan a sprint, cycle, or iteration, prep for sprint planning, check if the sprint is overcommitted, or pick what fits next sprint.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Sprint planner

Propose a realistic sprint the team can commit to. The team decides; this produces the draft and the reasoning.

## Inputs

1. **Capacity**: team members, days available (subtract PTO, holidays, on-call, meetings), and focus factor. Ask for PTO if no calendar connector.
2. **Velocity**: completed points (or issue count) for the last 3 to 6 sprints. With a connector, compute it; otherwise ask. See `references/capacity-math.md`.
3. **Backlog**: ranked, refined items with estimates. Unestimated or unrefined items get flagged, not planned (`backlog-groomer` can fix them first).
4. **Constraints**: deadlines, dependencies on other teams, carry-over from the current sprint, the product owner's priorities.

## Procedure

1. **Forecast capacity**: average velocity × (available person-days this sprint ÷ typical person-days). Plan to about 80 to 90% of it; leave room for bugs and interrupts the team usually gets.
2. **Carry-over first**: unfinished work from the current sprint, re-estimated for what's left.
3. **Draft a sprint goal** from the top priorities: one sentence about an outcome ("Customers can pay with Apple Pay on web"), not a list of tickets.
4. **Fill** in priority order with items that serve the goal, respecting dependencies (don't plan B before A). Add a small amount of tech debt or bug work if the team has an agreed ratio.
5. **Check risks**: one person holding most of the points, items over 8 points or 3 days (split them), external dependencies with no confirmed date, the goal depending on a single risky item.

## Output

```
Sprint 42 · Dec 8 – Dec 19 · Goal: Customers can pay with Apple Pay on web

Capacity: 34 pts (avg velocity 38 × 9/10 person-days; Sam out Dec 18–19)
Planned: 31 pts (91%)

| Key | Title | Pts | Owner | Why it's in |
| PAY-210 | Apple Pay button on checkout | 5 | Priya | Goal |
| ... |

Stretch (if capacity frees up): PAY-233 (3)
Not planned: PAY-198 (unestimated), PAY-240 (blocked on Legal)

Risks
- PAY-215 is 13 pts; split before committing
- Priya has 18 of 31 points
```

## Applying it

With a connector and the user's go-ahead, create or update the sprint, set the goal, and move the agreed tickets into it. Never start or close a sprint, reassign people, or change estimates without explicit approval for that change.
