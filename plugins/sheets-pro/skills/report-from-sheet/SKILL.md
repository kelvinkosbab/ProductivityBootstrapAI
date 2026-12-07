---
name: report-from-sheet
description: Turns spreadsheet data into a written report, such as a weekly or monthly business update, KPI summary, sales or pipeline report, budget-vs-actual review, or project status, with headline numbers, what changed and why, charts, and caveats, delivered as a doc, email, or slides. Works with Google Sheets, Excel, or CSV. Use when the user asks to write a report, summary, update, or commentary from a spreadsheet, explain this month's numbers, or turn a sheet into a doc or email.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Report from sheet

Readers want to know what happened, why, and what to do about it. The sheet has the numbers; the report adds the meaning.

## 1. Frame it

- **Period** and **comparison**: this week vs. last week, month vs. same month last year, actual vs. plan or budget.
- **Audience**: executives (5 headline numbers, decisions), the team (more detail), a client (outcomes, no internal jargon).
- **Format**: email, doc (Google Docs, Word, Confluence, Notion), or slides (`deck-builder`).

If the user has a previous report, match its structure so readers can compare.

## 2. Compute (don't eyeball)

Use `spreadsheet-analyst`'s approach: profile the data, check totals reconcile, then calculate each metric for the period and the comparison, the change, and the % change. Find the **drivers**: which segment, product, region, or person explains most of the change. Note data problems that affect the numbers.

## 3. Write

```
Sales update · November 2026

Headline: Revenue $1.42M, up 18% on November last year and 6% over plan.

Key numbers
| Metric | Nov 2026 | Nov 2025 | Change | vs. plan |
| Revenue | $1.42M | $1.20M | +18% | +6% |
| New customers | 84 | 71 | +18% | −2% |

What drove it
- West region added $160K, mostly two enterprise deals (rows 212, 240).
- Churn rose to 3.1% (from 2.4%); concentrated in the Starter plan.

Watch / next steps
- Starter churn: propose a review with Customer Success.

Notes: 14 orders with no region ($38K) excluded.
```

Rules:
- Lead with the one-sentence headline. Every number in the text must match the sheet; cite the tab or range for anything surprising.
- Explain change with drivers from the data. If the cause isn't in the data, say "the data doesn't show why" and suggest who might know; never invent reasons.
- Round for reading ($1.42M, 18%); keep exact values in the table.
- One or two charts at most, titled with the takeaway (see `pivot-and-dashboard` for chart choice).

## 4. Deliver

Draft in chat first. With a connector and the user's go-ahead, create the doc, save an email draft, or build slides. For a recurring report, offer to save the structure as a template, and to automate the data refresh (`spreadsheet-automation`).
