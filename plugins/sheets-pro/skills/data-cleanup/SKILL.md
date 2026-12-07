---
name: data-cleanup
description: Cleans messy spreadsheet data safely, fixing duplicates, inconsistent names and categories, stray spaces, numbers and dates stored as text, split or merged columns, and missing values, with every change logged and the original kept. Works on Google Sheets, Excel, and CSV. Use when the user asks to clean, dedupe, standardize, normalize, fix formatting in, merge, or prepare a spreadsheet or list (contacts, CRM exports, survey results) for analysis or import.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Data cleanup

Clean data without losing any of it.

## 1. Profile first, change nothing

Report per column: type, blanks, distinct values, and problems found. Example:

```
Company (C): 1,204 rows, 38 blank, 412 distinct.
  Variants: "Acme Inc", "ACME, Inc.", "Acme Incorporated" (likely the same)
Signup date (F): 3 formats (12/05/2026, 2026-12-05, Dec 5); 9 unparseable
Email (D): 61 duplicates; 14 with trailing spaces; 3 invalid
```

## 2. Propose a plan, get a yes

List each transformation and how many rows it touches. Flag judgment calls: which duplicate wins (newest? most complete?), whether "Acme" and "Acme Labs" are the same company, US vs non-US date order. The user approves the plan or edits it.

## 3. Apply on a copy

- **Always** write to a new tab or file ("<name> cleaned"). Never modify the original.
- Add a **change log** tab: row, column, old value, new value, rule applied.
- Removed rows (duplicates, junk) go to a "removed" tab, not the bin.
- Common rules are in `references/cleanup-rules.md`.

## 4. Verify

Row counts reconcile (cleaned + removed = original), no new blanks were introduced, and spot-check 5 random rows against the original. Report the result in three lines.

## Personal data

Contact lists contain personal data. Don't send it anywhere the user didn't ask for, and don't enrich it from the web unless asked.
