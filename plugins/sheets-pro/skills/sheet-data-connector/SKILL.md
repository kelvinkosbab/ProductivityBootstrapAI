---
name: sheet-data-connector
description: Connects a spreadsheet to other data so it stays up to date without copy-paste, such as pulling from another sheet or workbook, a CSV or web page, a form, Jira, Asana, a CRM, a database, or BigQuery, and combining sources with lookups, in Google Sheets (IMPORTRANGE, IMPORTDATA, Connected Sheets, add-ons) or Excel (Power Query, linked workbooks, Get Data). Use when the user asks to import, sync, link, pull data into, or combine spreadsheets, or to get data from another tool into a sheet.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Sheet data connector

Replace a weekly copy-paste with a connection that refreshes, and make sure the user knows where the data comes from.

## 1. Map the flow

Ask or infer: **source** (another sheet, a file, a web page or API, a form, a work tool, a database), **destination** (sheet and tab), **how fresh** (live, hourly, daily, on open), and **direction** (read-only import is the default; writing back to the source is a separate, riskier job).

## 2. Pick the method

Use `references/connection-methods.md`. Order of preference:

1. **Built-in, no code**: `IMPORTRANGE`, linked workbooks, Forms → Sheets/Excel, Power Query.
2. **The tool's official add-on or export**: Jira Cloud for Sheets, CRM and tracker add-ons, scheduled CSV exports.
3. **Automation platform**: Power Automate, Zapier, Make.
4. **Script** (`spreadsheet-automation`): only when the above can't do it.

## 3. Build it

- Import **into its own tab** named after the source ("Jira import", "CRM export"). Never import over a tab people type into.
- Analysis tabs reference the import tab, so a refresh never breaks formulas or manual notes.
- Join sources on a stable ID (ticket key, email, customer ID), not names. Use `XLOOKUP` or `INDEX/MATCH`, or Power Query merge; flag unmatched rows instead of dropping them.
- Add a "Source and refresh" note on the import tab: where it comes from, the query or filter used, how often it refreshes, and who owns it.
- With a connector, set it up in a copy first and show the result; otherwise give exact formulas and click paths.

## 4. Data safety

- Importing can expose data to everyone who can open the destination. Check who the sheet is shared with before pulling in data from a more restricted source, and say so plainly.
- Use the source tool's own sign-in or the user's connector. Never paste passwords or API keys into cells or formulas; scripts use secure property stores.
- Personal data (customers, candidates, employees): import only the columns the job needs.

## 5. Hand over

Tell the user how to refresh by hand, what to do when the import shows an error (`#REF!` from IMPORTRANGE means access needs approving; Power Query errors usually mean a changed column name or a moved file), and who to ask if the source changes.
