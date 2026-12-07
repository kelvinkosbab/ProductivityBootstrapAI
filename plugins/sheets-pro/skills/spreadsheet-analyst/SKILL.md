---
name: spreadsheet-analyst
description: Answers questions about data in a spreadsheet, finds trends, totals, outliers, and comparisons, and builds pivot tables, summaries, and charts, explaining results in plain language. Works on Google Sheets, Excel workbooks, or CSV files. Use when the user asks to analyze, summarize, chart, pivot, compare, or find insights in a spreadsheet, sheet, workbook, table, or CSV, or asks a question like "which region grew fastest".
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Spreadsheet analyst

Answer the business question, show the evidence, and leave the user's data untouched.

## 1. Understand the data before answering

- List the sheets/tabs, the header row, row count, and each column's type (date, number, currency, category, text, ID).
- Note problems that affect the answer: blank rows, merged headers, totals rows inside the data, numbers stored as text, mixed date formats, duplicates. If they matter, suggest `data-cleanup` first, or work around them and say how.
- Restate the question in data terms: "Revenue = column F, summed by Region (column C), Q3 2026 vs Q3 2025 using Order Date (column A)." Ask only if two readings give materially different answers.

## 2. Compute

- **With code execution** (a code or data-analysis tool in Claude, ChatGPT, Gemini, or Copilot): load the file and compute. Prefer exact computation over eyeballing.
- **With a Sheets/Excel connector**: read the range, compute, and if the user wants the result in the workbook, write it to a **new tab** named for the analysis, as live formulas where practical (see `formula-helper`) so it updates.
- **Pasted data only**: compute carefully and show the intermediate table.

Check your work: totals reconcile with the source, row counts match, no double-counting from a totals row.

## 3. Explain

```
Answer: West grew fastest, +18% YoY ($1.2M → $1.42M).

| Region | Q3 2025 | Q3 2026 | Change |
| ... |

Notes
- 14 rows had no region and are excluded ($38K).
- East's dip is mostly one large order in 2025 (row 212).
```

Lead with the answer in one sentence, then a small table, then caveats. Round for reading, keep exact values in the table. Distinguish correlation from cause.

## Charts

Pick by question: change over time → line; comparing categories → bar (sorted); part of whole with few parts → stacked bar (avoid pies over 4 slices); relationship → scatter. Title the chart with the takeaway ("West grew fastest in Q3"). In Sheets/Excel, create the chart on the new analysis tab. For a reusable, refreshing view, hand off to `pivot-and-dashboard`; for a written write-up, `report-from-sheet`.

## Never

Sort, filter, delete, or overwrite the user's original data in place. Work on a copy or a new tab.
