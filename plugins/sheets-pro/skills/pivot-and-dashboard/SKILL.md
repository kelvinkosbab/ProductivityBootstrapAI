---
name: pivot-and-dashboard
description: Builds pivot tables, summary tables, charts, slicers, and one-page dashboards inside a Google Sheets or Excel workbook so the numbers update as data changes, and explains how to filter and read them. Use when the user asks for a pivot table, a dashboard, KPIs on one page, a chart in the sheet, slicers or filters, or "summarize this data by X in my spreadsheet".
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Pivot and dashboard

Answer one or more recurring questions with live objects in the workbook, not a one-off answer in chat.

## 1. Prepare the source

The data must be one clean table: one header row, no merged cells, no subtotal rows, real dates and numbers. If it isn't, fix a copy first (`data-cleanup`). In Excel, convert it to a Table so pivots and charts grow with new rows; in Sheets, point pivots at whole columns (`Data!A:H`).

## 2. Agree the questions

A dashboard answers 3 to 6 questions, such as "Revenue by month, this year vs. last", "Open tasks by owner", "Top 10 customers". Write them down with the user before building; each becomes one tile.

## 3. Build each tile

Use `references/pivot-and-chart-guide.md` for click paths and formula alternatives in each app.

- **Pivot table** when the user wants to slice and drill. Rows = the category, Values = SUM/COUNT/AVERAGE, Filters for period. Name it after its question.
- **Formula summary** (`QUERY` in Sheets; `SUMIFS`/`COUNTIFS`, `GROUPBY`/`PIVOTBY` in current Excel) when the layout must stay fixed or feed a chart cleanly.
- **Chart** per tile, chosen by the question: over time → line or column; compare categories → sorted bar; part of a whole with few parts → stacked bar; two measures → combo or scatter. Title with the takeaway once it's known; label directly; avoid 3D and pies over 4 slices.
- **KPI cards**: a big number cell with the comparison under it (`▲ 18% vs. last month`) using conditional formatting for color.
- **Slicers / filters**: one shared period and one shared segment control (Sheets: Data → Add a slicer; Excel: PivotTable Analyze → Insert Slicer / Timeline) connected to every pivot on the page.

## 4. Lay out the dashboard tab

Title and "as of" date at the top, slicers under it, KPI cards in a row, then charts in a grid in order of importance, with a small note on data source and refresh. Hide gridlines; leave the source data on its own tab.

## 5. Where to build

- **With a Sheets or Excel connector**: add a new "Dashboard" tab (never change the source tab), create pivots, charts, and slicers, and report what was built.
- **Without one**: give step-by-step click paths and formulas for each tile, or generate an `.xlsx` with pivots and charts if a spreadsheet tool is available.

Close with how to refresh: Sheets pivots and formulas update on their own; Excel pivots need Data → Refresh All (or set "Refresh data when opening the file").
