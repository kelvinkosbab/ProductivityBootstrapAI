# Apps Script snippets (Google Sheets)

Paste into Extensions → Apps Script. Adjust the constants at the top. Test on a copy first.

## Shared helper: find columns by header

```javascript
function headerIndex_(sheet) {
  const headers = sheet.getRange(1, 1, 1, sheet.getLastColumn()).getValues()[0];
  const map = {};
  headers.forEach((h, i) => (map[String(h).trim()] = i));
  return map;
}
```

## Weekly summary email of overdue tasks

```javascript
/**
 * Emails a list of overdue, unfinished tasks.
 * Sheet: "Tasks" with headers Task, Owner, Status, Due.
 * Turn off: Apps Script → Triggers → delete the trigger for sendOverdueSummary.
 */
const SHEET = 'Tasks';
const RECIPIENTS = Session.getActiveUser().getEmail(); // test with yourself first

function sendOverdueSummary() {
  const sheet = SpreadsheetApp.getActive().getSheetByName(SHEET);
  const col = headerIndex_(sheet);
  const rows = sheet.getDataRange().getValues().slice(1);
  const today = new Date();
  const overdue = rows.filter(r => r[col['Status']] !== 'Done' && r[col['Due']] instanceof Date && r[col['Due']] < today);
  if (overdue.length === 0) return;
  const lines = overdue.map(r => `• ${r[col['Task']]} (${r[col['Owner']]}, due ${Utilities.formatDate(r[col['Due']], Session.getScriptTimeZone(), 'MMM d')})`);
  MailApp.sendEmail(RECIPIENTS, `${overdue.length} overdue tasks`, lines.join('\n') + `\n\n${SpreadsheetApp.getActive().getUrl()}`);
}
```
Trigger: Triggers → Add trigger → `sendOverdueSummary` → Time-driven → Week timer → Monday 8–9 AM.

## Timestamp a row when Status changes

```javascript
/** Writes today's date in "Done date" when Status is set to Done. Simple trigger: no setup needed. */
function onEdit(e) {
  const sheet = e.range.getSheet();
  if (sheet.getName() !== 'Tasks' || e.range.getRow() === 1) return;
  const col = headerIndex_(sheet);
  if (e.range.getColumn() !== col['Status'] + 1) return;
  const doneCell = sheet.getRange(e.range.getRow(), col['Done date'] + 1);
  if (e.value === 'Done' && !doneCell.getValue()) doneCell.setValue(new Date());
}
```

## Archive finished rows (moves, never deletes data)

```javascript
/** Moves rows with Status = Done and Done date older than 30 days to "Archive". */
function archiveDone() {
  const ss = SpreadsheetApp.getActive();
  const sheet = ss.getSheetByName('Tasks');
  const archive = ss.getSheetByName('Archive') || ss.insertSheet('Archive');
  const col = headerIndex_(sheet);
  const values = sheet.getDataRange().getValues();
  const cutoff = new Date(Date.now() - 30 * 24 * 3600 * 1000);
  const keep = [values[0]], move = [];
  values.slice(1).forEach(r => (r[col['Status']] === 'Done' && r[col['Done date']] instanceof Date && r[col['Done date']] < cutoff ? move : keep).push(r));
  if (move.length === 0) return;
  if (archive.getLastRow() === 0) archive.appendRow(values[0]);
  archive.getRange(archive.getLastRow() + 1, 1, move.length, move[0].length).setValues(move);
  sheet.clearContents();
  sheet.getRange(1, 1, keep.length, keep[0].length).setValues(keep);
}
```

## Pull JSON from a web API into a tab

```javascript
/** Store the API key in Project Settings → Script Properties as API_KEY, never in code. */
function refreshFromApi() {
  const key = PropertiesService.getScriptProperties().getProperty('API_KEY');
  const res = UrlFetchApp.fetch('https://api.example.com/v1/items', { headers: { Authorization: `Bearer ${key}` } });
  const items = JSON.parse(res.getContentText());
  const rows = [['ID', 'Name', 'Status', 'Updated']].concat(items.map(i => [i.id, i.name, i.status, i.updated_at]));
  const sheet = SpreadsheetApp.getActive().getSheetByName('Import') || SpreadsheetApp.getActive().insertSheet('Import');
  sheet.clearContents();
  sheet.getRange(1, 1, rows.length, rows[0].length).setValues(rows);
}
```
