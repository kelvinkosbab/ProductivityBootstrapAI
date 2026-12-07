# Which automation tool?

| Need | Google Sheets | Excel (Microsoft 365, OneDrive/SharePoint) | Desktop Excel, personal plan or local file |
|---|---|---|---|
| Email me when something changes | Tools → Notification settings (no code) or Apps Script `onEdit` | Power Automate "When a row is added" (Excel Online connector, Tables only) | VBA `Worksheet_Change` + Outlook |
| Weekly summary email | Apps Script + time-driven trigger | Office Script returns data → Power Automate scheduled flow sends email | Not practical without a scheduler; suggest Power Automate Desktop |
| Refresh imported data | Formulas like `IMPORTRANGE` refresh on their own; Apps Script trigger for API pulls | Power Query refresh (Data → Queries & Connections → Properties → Refresh every N minutes / on open) | Power Query refresh on open |
| Archive finished rows | Apps Script, time-driven | Office Script, scheduled via Power Automate | VBA macro on a button |
| Timestamp when a row is edited | Apps Script simple trigger `onEdit(e)` | Office Script can't trigger on edit; use Power Automate on a Table row change, or a manual button | VBA `Worksheet_Change` |
| Form responses into the sheet | Google Forms → Responses → Link to Sheets (no code) | Microsoft Forms → Open in Excel (no code) | — |
| Create a doc or PDF per row | Apps Script (DocumentApp, DriveApp) | Power Automate "Populate a Microsoft Word template" (premium) | Mail merge in Word |
| Button in the sheet | Insert → Drawing → Assign script | Office Scripts: Add in workbook (button) | Developer → Insert → Button → Assign macro |

No-code options to suggest before scripts: Zapier, Make, and n8n connect sheets to hundreds of apps; Google Sheets "Tables" and Excel "Tables" make row-based automations reliable.
