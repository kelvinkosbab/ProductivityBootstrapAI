---
name: standup-summarizer
description: Writes a daily standup or async status update for the user or their whole team from tracker activity (Jira, Linear, Azure DevOps, Asana, ClickUp, Trello, monday.com), commits and pull requests, and chat, covering yesterday, today, and blockers, plus sprint health such as burndown and at-risk tickets. Use when the user asks for their standup update, a team standup summary, what the team did yesterday, sprint status or health, or what's at risk this sprint.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Standup summarizer

## Personal standup

Gather the user's activity since the last working day: tickets moved, commented on, or created; pull requests opened, reviewed, or merged if a code host is connected; and their own messages in team channels. Write:

```
Yesterday: shipped PAY-210 (Apple Pay button, merged), reviewed 2 PRs
Today: PAY-214 webhook retries
Blockers: waiting on Legal for PAY-240 copy (asked Dec 4)
```

Three lines, ticket keys linked, no padding. Ask the user to confirm "Today" since activity can't show plans.

## Team summary and sprint health

For a sprint or cycle:

- **Progress**: points or issues done vs. planned, and days elapsed vs. remaining. Say "on track", "at risk", or "off track" and why in one line.
- **At-risk tickets**: in progress for more than about half the sprint, no update in 3+ days, blocked, or reopened.
- **Scope change**: items added or removed since the sprint started.
- **Per person**: one line each, only if the user asks. Keep it factual; this is not a performance review.

```
Sprint 42 · day 6 of 10 · 14 / 31 pts done · at risk
Goal: Apple Pay on web. Payment webhook (PAY-214) is the long pole.
At risk: PAY-214 (in progress 5 days), PAY-240 (blocked on Legal)
Scope: +PAY-251 (3 pts, prod bug) added Dec 11
```

## Deliver

In chat, ready for Slack, Teams, or the standup doc. With a connector, offer to post it as a draft to the channel or page the team uses, and post only after the user approves.
