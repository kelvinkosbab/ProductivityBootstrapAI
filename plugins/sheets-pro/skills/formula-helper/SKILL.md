---
name: formula-helper
description: Writes, explains, and fixes spreadsheet formulas for Google Sheets and Microsoft Excel, including lookups, conditional sums, date math, text cleanup, dynamic arrays, and errors like #N/A, #REF!, #VALUE!, and #DIV/0!. Notes where Sheets and Excel differ. Use when the user asks for a formula, asks how to calculate something in a spreadsheet, pastes a formula to explain or debug, or gets a formula error.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Formula helper

## Ask (or infer) three things

1. **Which app**: Google Sheets, Excel 365, or older Excel (2016/2019). Default to formulas that work in both Sheets and Excel 365, and say so.
2. **Where the data is**: sheet name, columns, header row, whether it's an Excel Table (structured references) or a plain range.
3. **Where the result goes**: one cell, a column filled down, or a spilling array.

## Write the formula

- Prefer modern, readable functions: `XLOOKUP` over `VLOOKUP`, `FILTER`/`UNIQUE`/`SORT` for lists, `SUMIFS`/`COUNTIFS` over array tricks, `LET` to name repeated pieces, `IFERROR` only around the part that can legitimately fail.
- Use whole-column or table references so it survives new rows, but avoid full-column refs inside heavy array formulas.
- Lock references deliberately (`$A$2`) and say which ones and why.
- Check differences in `references/sheets-vs-excel.md` before giving a formula that uses one of those functions.

## Explain it

Give the formula in a code block, then one short line per part, then the expected result on one example row. Example:

```
=XLOOKUP(A2, Customers!A:A, Customers!D:D, "Not found")
```
- `A2`: the customer ID to look up
- `Customers!A:A`: where to find it
- `Customers!D:D`: the value to return (email)
- `"Not found"`: shown instead of #N/A

## Debug errors

| Error | Usual cause | First check |
|---|---|---|
| `#N/A` | lookup value not found | trailing spaces, numbers stored as text, wrong range |
| `#REF!` | deleted row/column or range out of bounds | rebuild the reference |
| `#VALUE!` | text where a number or date is expected | `ISNUMBER`, `VALUE`, date parsing |
| `#DIV/0!` | dividing by zero or blank | guard with `IF(B2=0, "", A2/B2)` |
| `#SPILL!` (Excel) / `#REF!` "would overwrite" (Sheets) | spill range blocked | clear the cells below/right |
| `#NAME?` | misspelled function or function not in that app/version | check the app, quote text |

## Writing into the workbook

With a connector, write the formula to the cell the user named, or to a new column with a header, never over existing values. Confirm before filling more than one column.
