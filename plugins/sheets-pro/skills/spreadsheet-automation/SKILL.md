---
name: spreadsheet-automation
description: Automates repetitive spreadsheet work with Google Apps Script for Google Sheets, or Office Scripts and Power Automate for Excel, such as a weekly summary email, a nightly data refresh, auto-archiving finished rows, timestamps on edit, reminders for overdue items, or generating docs from rows, and explains how to install, test, and schedule it safely. Also covers recording macros and VBA for desktop Excel. Use when the user asks to automate a spreadsheet, write a script or macro, run something on a schedule, send an email from a sheet, or "make this happen automatically".
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Spreadsheet automation

Write small, readable automations a non-programmer can install, understand, and turn off.

## 1. Pin down the job

- **Trigger**: on a schedule (every Monday 8 AM), on edit, on form submit, or on a button.
- **Action**: what changes, where, and what it sends to whom.
- **App and plan**: Google Sheets (any account) or Excel. For Excel, Office Scripts need a business or education Microsoft 365 license and a workbook in OneDrive or SharePoint; on a personal plan or a local file, use a recorded macro or VBA in desktop Excel instead.

Pick the tool with `references/automation-options.md`. Prefer no-code first: a built-in feature (Sheets notification rules, Excel's Data → Refresh on open, a form linked to the sheet) beats a script.

## 2. Write the script

- **Google Sheets**: Apps Script (Extensions → Apps Script). Templates for common jobs are in `references/apps-script-snippets.md`.
- **Excel on the web or Microsoft 365**: Office Scripts (Automate → New Script), TypeScript with `function main(workbook: ExcelScript.Workbook)`. Schedule or connect it to email and Teams with Power Automate's "Run script" action. Templates in `references/office-scripts-snippets.md`.
- **Desktop Excel without Office Scripts**: VBA in a macro-enabled `.xlsm` (Developer → Visual Basic), or record a macro first and tidy it.

Rules for every script:
- A short comment block at the top: what it does, which sheet and columns it touches, how to turn it off.
- Settings (sheet names, columns, recipients) in constants at the top, not scattered.
- Look up columns by header name, not hard-coded letters, so it survives inserted columns.
- Never delete data. Archive to another tab, or mark rows.
- Anything that emails people: send to the user only until they've tested it, then to the real list.
- Batch reads and writes (one `getValues`/`setValues` or one range load) instead of cell-by-cell loops, to stay inside time limits.
- No passwords or API keys in the script. Apps Script: Script Properties; Power Automate: connections.

## 3. Install, test, schedule (walk them through it)

1. Make a copy of the sheet and test there first.
2. Paste the script, save, run it once by hand, and approve the permission screen. Explain what the permissions mean in plain words ("lets this script read this spreadsheet and send email as you").
3. Check the result together, then add the trigger: Apps Script → Triggers → Add trigger; Power Automate → Scheduled cloud flow → Run script.
4. Tell them how to stop it: delete the trigger or turn off the flow.

## 4. Limits to mention

Apps Script: 6 minutes per run; email 100 recipients a day on personal accounts and 1,500 on Google Workspace; time-based triggers total 90 minutes a day on personal accounts and 6 hours on Workspace. Power Automate's Run script: 1,600 calls per user per day and 120 seconds per call; Office Scripts can't call outside web services directly. Quotas change, so check the vendor page when a job is close to a limit.

Never install, run, or schedule anything yourself without the user's explicit go-ahead.
