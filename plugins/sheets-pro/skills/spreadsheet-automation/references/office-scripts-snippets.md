# Office Scripts and Power Automate snippets (Excel)

Office Scripts: Excel on the web, Windows, or Mac → Automate → New Script. Requires a business or education Microsoft 365 license and a workbook in OneDrive for Business or SharePoint. Test on a copy first.

## Return overdue tasks for a weekly email (script + flow)

```typescript
/**
 * Returns overdue, unfinished tasks from the "Tasks" table as text.
 * Used by a Power Automate flow that emails the result.
 */
function main(workbook: ExcelScript.Workbook): string {
  const table = workbook.getTable("Tasks");
  const headers = table.getHeaderRowRange().getValues()[0] as string[];
  const col = (name: string) => headers.indexOf(name);
  const rows = table.getRangeBetweenHeaderAndTotal().getValues();
  const today = new Date();
  const overdue = rows.filter(r =>
    r[col("Status")] !== "Done" &&
    typeof r[col("Due")] === "number" &&
    excelDate(r[col("Due")] as number) < today);
  return overdue.map(r => `• ${r[col("Task")]} (${r[col("Owner")]})`).join("\n");
}

// Excel stores dates as serial numbers (days since 1899-12-30).
function excelDate(serial: number): Date {
  return new Date(Math.round((serial - 25569) * 86400 * 1000));
}
```

Flow (Power Automate → Create → Scheduled cloud flow, weekly):
1. **Excel Online (Business) → Run script**: pick the file and this script.
2. **Condition**: result is not empty.
3. **Office 365 Outlook → Send an email (V2)**: To yourself first; Body = the script's `result`.

Turn off: Power Automate → My flows → the flow → Turn off.

## Stamp the date when Status becomes Done (button or scheduled)

Office Scripts can't run on every edit. Run this from a button (Automate → script → Add in workbook) or on a schedule.

```typescript
function main(workbook: ExcelScript.Workbook) {
  const table = workbook.getTable("Tasks");
  const headers = table.getHeaderRowRange().getValues()[0] as string[];
  const status = headers.indexOf("Status"), done = headers.indexOf("Done date");
  const body = table.getRangeBetweenHeaderAndTotal();
  const values = body.getValues();
  const todaySerial = Math.floor(Date.now() / 86400000) + 25569;
  values.forEach(r => { if (r[status] === "Done" && r[done] === "") r[done] = todaySerial; });
  body.setValues(values);
}
```
Format the Done date column as a date.

## Archive finished rows to another table (moves, never deletes data)

```typescript
function main(workbook: ExcelScript.Workbook) {
  const tasks = workbook.getTable("Tasks");
  const archive = workbook.getTable("Archive"); // same columns as Tasks
  const headers = tasks.getHeaderRowRange().getValues()[0] as string[];
  const status = headers.indexOf("Status");
  const rows = tasks.getRangeBetweenHeaderAndTotal().getValues();
  const moving = rows.filter(r => r[status] === "Done");
  if (moving.length === 0) return;
  archive.addRows(-1, moving);
  // Remove from Tasks bottom-up so indexes stay valid.
  for (let i = rows.length - 1; i >= 0; i--) {
    if (rows[i][status] === "Done") tasks.deleteRowsAt(i, 1);
  }
}
```

## Limits

Run script in Power Automate: 1,600 calls per user per day, 120 seconds per call. Office Scripts can't call external web services with `fetch` when run from Power Automate; use Power Automate's HTTP or connector actions to fetch data, then pass it to the script as a parameter.

## Desktop Excel without Office Scripts: VBA

```vba
' Stamps today's date in column H when column D (Status) is set to "Done".
Private Sub Worksheet_Change(ByVal Target As Range)
    If Target.Column = 4 And Target.Row > 1 And Target.Cells.Count = 1 Then
        If Target.Value = "Done" And Me.Cells(Target.Row, 8).Value = "" Then
            Me.Cells(Target.Row, 8).Value = Date
        End If
    End If
End Sub
```
Paste into the sheet's code module (right-click the sheet tab → View Code) and save as `.xlsm`.
