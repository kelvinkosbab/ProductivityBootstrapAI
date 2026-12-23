---
name: cloud-cost-report
description: Explains an AWS or Google Cloud bill in plain language, showing what was spent, what changed since last month and why, what looks unusual, the forecast against budget, and where to save, as a short report for a manager or finance. Use when the user asks why their AWS or GCP bill went up, wants a cloud cost summary, spend by team or service, a budget check, or ideas to cut cloud costs, or shares a cost export, invoice, or Cost Explorer screenshot.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Cloud cost report

## 1. Get the numbers

Load `references/cost-sources.md` for where to find them in each cloud.

- **No connector:** ask for a cost CSV grouped by service for the last two full months (the reference has the click path), an invoice PDF, or a pasted table.
- **With an AWS or Google Cloud tool:** read costs only. Say which account or project and period you're reading. Some cost lookups are themselves billed (AWS charges per Cost Explorer API request; BigQuery bills by data scanned), so ask for grouped data once instead of making many small calls. Creating a saved report or export needs a yes first.

Settle these before comparing:

- **Same length and complete.** Compare full months, or the same number of days. The last day or two is usually incomplete.
- **Same measure.** Pick one: before or after credits, with or without tax and support, amortized or as charged. State it in the report.
- **Same currency.** Never add different currencies together.

## 2. Find the story

1. Total, change in money and percent, and forecast against budget if there is one.
2. The three to five services, projects, or teams that explain most of the change. Check that they add up to it, and show the rest as "everything else".
3. For each one, split usage (more of it) from price (a new rate, or an expired discount or credit) when the data allows it.
4. Anything odd: a sudden daily jump, a new service or region, spend with no owner or tag.

Say "caused by" only when the data shows it. Otherwise say "coincides with" and name who could confirm.

## 3. Write the report

```
AWS costs, November 2026 · production account · after credits, before tax
$18,420, up $3,110 (+20%) from October. Forecast for December: $18,900 against a $17,000 budget.

What changed
- Database (RDS): +$1,900. A larger instance has run since Nov 6. Owner: needs confirming.
- Data transfer: +$820. Coincides with the Nov 12 launch.
- Everything else: +$390

Worth a look
1. 14 unattached storage volumes, about $210 a month. Check with the owner before removing.
2. Test servers run nights and weekends. Stopping them could save about $600 a month (estimate: 65% of $920).

Questions for engineering
- Is the larger database size permanent?

Source: Cost Explorer, by service, Oct 1 to Nov 30, read Dec 3.
```

Keep it to one page and explain service names in everyday words. Label every saving as an estimate and show the math. Offer an email or slide version.

## 4. Savings ideas

List them with estimated saving, effort, and risk, easiest first. Never stop, resize, or delete a resource, buy a savings plan or commitment, or change a budget. Commitments usually can't be undone, so those go to the person who owns the budget. With the user's approval, turn an idea into a ticket using `ticket-writer`.
