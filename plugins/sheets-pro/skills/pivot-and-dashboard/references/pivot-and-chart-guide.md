# Pivots, charts, and slicers: Google Sheets vs. Excel

| Task | Google Sheets | Excel (Microsoft 365) |
|---|---|---|
| Create a pivot table | Select data → Insert → Pivot table → New sheet | Select data → Insert → PivotTable → New worksheet |
| Group dates by month/quarter | Right-click a date in rows → Create pivot date group | Right-click a date → Group → Months, Quarters, Years |
| Show values as % of total | Values → Summarize by SUM → Show as % of grand total | Value Field Settings → Show Values As → % of Grand Total |
| Slicer / timeline | Data → Add a slicer (applies to charts and pivots on the sheet) | PivotTable Analyze → Insert Slicer / Insert Timeline → Report Connections to link several pivots |
| Refresh | Automatic | Data → Refresh All; PivotTable Options → Data → Refresh data when opening the file |
| Formula pivot | `=QUERY(Data!A:H,"select C, sum(F) where A >= date '2026-01-01' group by C order by sum(F) desc",1)` | `=PIVOTBY(Data[Region], Data[Month], Data[Revenue], SUM)` or `=GROUPBY(Data[Region], Data[Revenue], SUM)` |
| Top N | `=SORTN(...)` or QUERY with `limit 10` | `=TAKE(SORTBY(...), 10)` |
| Insert chart | Insert → Chart, then Chart editor | Insert → Recommended Charts |
| Sparkline in a cell | `=SPARKLINE(B2:M2)` | Insert → Sparklines → Line |
| KPI color | Format → Conditional formatting (custom formula) | Home → Conditional Formatting → New Rule → Use a formula |

Excel's `GROUPBY` and `PIVOTBY` are in current Microsoft 365 builds; for older Excel, use a PivotTable or `SUMIFS`. Verify function availability for the user's version when it matters.

## Chart picker

| Question | Chart |
|---|---|
| How did it change over time? | Line (many points) or column (few periods) |
| Which is biggest? | Horizontal bar, sorted |
| What's the mix? | Stacked bar or 100% stacked bar; pie only for 2 to 4 parts |
| Is A related to B? | Scatter |
| Actual vs. target | Bar with target line, or bullet-style bar |
| Two measures, one time axis | Combo (column + line, second axis labeled) |
