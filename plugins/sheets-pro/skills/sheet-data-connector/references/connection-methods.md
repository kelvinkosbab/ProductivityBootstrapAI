# Connection methods

## Google Sheets

| Source | Method | Notes |
|---|---|---|
| Another Google Sheet | `=IMPORTRANGE("<sheet URL>", "Tab!A:F")` | First use asks to "Allow access". Refreshes on its own. Wrap in `QUERY` to filter: `=QUERY(IMPORTRANGE(url,"Tab!A:F"),"select Col1, Col3 where Col5 = 'Open'",1)` |
| CSV or TSV at a public URL | `=IMPORTDATA("<url>")` | Refreshes about hourly |
| Table or list on a web page | `=IMPORTHTML("<url>", "table", 1)` | Breaks if the page layout changes |
| XML or specific page elements | `=IMPORTXML("<url>", "<xpath>")` | Fragile; prefer an API |
| Google Forms | Form → Responses → Link to Sheets | Live, no code |
| Jira Cloud | **Jira Cloud for Sheets** add-on (Extensions → Add-ons): import by JQL or saved filter, or the `=JIRA("<JQL>")` function | A Workspace admin may need to allow add-ons |
| BigQuery and Looker | **Connected Sheets** (Data → Data connectors) | Workspace editions that include it; pivots and charts over billions of rows |
| Amazon Athena or Redshift | Export the query result as CSV, or a Marketplace add-on your admin allows | Use `cloud-query-helper` for the SQL; keep only the columns needed |
| CRMs, trackers, ads, finance tools | The vendor's Sheets add-on, or a scheduled export to Drive | Check the Google Workspace Marketplace |
| Any REST API | Apps Script with `UrlFetchApp` on a timer (`spreadsheet-automation`) | Store keys in Script Properties |
| Many apps without code | Zapier, Make, n8n "add row" steps | Good for event-based syncs |

## Excel

| Source | Method | Notes |
|---|---|---|
| Another workbook | Power Query: Data → Get Data → From File → From Workbook; or a linked formula `='[Budget.xlsx]Sheet1'!A1` | Power Query is sturdier than links; links break when files move |
| Folder of CSV or Excel files | Power Query: Get Data → From Folder → Combine | Great for monthly exports with the same columns |
| SharePoint list or OneDrive file | Power Query: Get Data → From Online Services / SharePoint | Uses the user's Microsoft 365 sign-in |
| Web page table | Power Query: Data → From Web | Desktop Excel; refresh on open or every N minutes |
| REST API returning JSON | Power Query: From Web, then expand JSON | Credentials stored in Excel's data source settings, not cells |
| SQL Server, other databases | Get Data → From Database | Usually desktop Excel on Windows; follow company data policy |
| BigQuery, Athena, Redshift | Get Data → From Database or From Other Sources, using the vendor's ODBC driver | Usually desktop Excel on Windows; import a summary, not raw rows |
| Microsoft Forms | Forms → Open results in Excel | Live in Excel for the web |
| Jira, Asana, CRMs | The vendor's Excel add-in or export; or Power Automate flows that add rows to an Excel Table | Check AppSource (Insert → Get Add-ins) |
| Many apps without code | Power Automate, Zapier, Make "add a row to a table" | Excel file must be in OneDrive or SharePoint, data in a Table |

Refresh in Excel: Data → Refresh All; Queries & Connections → Properties → "Refresh every N minutes" and "Refresh data when opening the file". Power Query in Excel for the web can refresh many, but not all, source types; desktop Excel supports the most.

## Combining sources

- Join on IDs; normalize them first (trim, same case, numbers vs. text).
- Sheets: `=XLOOKUP(A2, 'CRM import'!A:A, 'CRM import'!D:D, "not found")`.
- Excel: Power Query → Merge Queries (Left Outer) keeps every row from the main table and shows unmatched ones as null.
- Count unmatched rows and show them; don't silently drop them.
