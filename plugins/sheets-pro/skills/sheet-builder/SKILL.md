---
name: sheet-builder
description: Designs and builds a working spreadsheet from a plain description, such as a project tracker, budget, expense log, content calendar, hiring pipeline, inventory list, or OKR sheet, with tabs, headers, dropdowns, validation, conditional formatting, and formulas, in Google Sheets or Excel. Use when the user asks to make, create, set up, or design a spreadsheet, tracker, template, budget, or log, or asks "can you build me a sheet for...".
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Sheet builder

Build a sheet someone can start using today, that still works when 500 rows are added and a colleague edits it.

## 1. Understand the job (ask only what changes the design)

- **What it tracks** (one row = one what? a task, an expense, a candidate) and **who uses it** (just them, a team, someone who only reads it).
- **What they need to see**: totals, status counts, overdue items, a chart.
- **App**: Google Sheets or Excel. Default to formulas that work in both.

If it matches a pattern in `references/sheet-patterns.md`, start from that pattern and say so.

## 2. Design before building

Show a short plan and get a yes:

```
Tabs: Tasks (data entry) · Summary (counts and chart) · Lists (dropdown values)
Tasks columns: ID · Task · Owner▾ · Status▾ · Priority▾ · Due date · Done date · Days late (formula)
Rules: Status dropdown from Lists!A:A; Due date must be a date; overdue rows turn red
Summary: open tasks by owner, by status, overdue count, burn-up chart
```

Design rules:
- **One table per tab, one header row, no merged cells, no blank rows or columns inside the data.** Analysis, filters, and pivots depend on it.
- **Inputs vs. formulas**: shade or label calculated columns and protect them (Sheets: protected ranges; Excel: lock cells and protect the sheet, or use a Table with calculated columns).
- **Dropdown values live on a Lists tab**, not typed into each rule, so they're easy to change.
- **Dates are real dates, money is a number with currency format**, never text.
- **Summary tab uses formulas over whole columns or tables** (`COUNTIFS`, `SUMIFS`, `FILTER`, `UNIQUE`) so new rows are picked up automatically. In Excel, convert data to a Table (Ctrl+T) and use structured references.
- Freeze the header row; set sensible column widths; add a short "How to use" note at the top of the Summary tab or in a README tab.

## 3. Build

- **With a Sheets or Excel connector**: create the file in the folder the user names, then the tabs, headers, validation, conditional formatting, formulas, and a few example rows marked as examples. Share only if asked.
- **With code execution and an xlsx tool**: generate an `.xlsx` file (opens in both Excel and Google Sheets).
- **With neither**: give the tab layouts as tables, each formula in a code block with the cell it goes in, and click-by-click steps for validation and conditional formatting (Sheets: Data → Data validation, Format → Conditional formatting; Excel: Data → Data Validation, Home → Conditional Formatting).

## 4. Hand over

One short paragraph on how to use it, which columns to fill in, and which to leave alone. Offer next steps: a dashboard (`pivot-and-dashboard`), a weekly summary (`report-from-sheet`), or automation such as a weekly email or importing from a form (`spreadsheet-automation`, `sheet-data-connector`).
