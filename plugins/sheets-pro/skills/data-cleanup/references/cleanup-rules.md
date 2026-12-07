# Common cleanup rules

| Problem | Rule | Sheets / Excel formula idea |
|---|---|---|
| Stray spaces | trim and collapse internal spaces | `=TRIM(A2)`; Excel also `CLEAN` for non-printing characters |
| Non-breaking spaces from web copies | replace `CHAR(160)` with a space | `=SUBSTITUTE(A2, CHAR(160), " ")` |
| Inconsistent case | Proper case for names, lowercase for emails | `=PROPER(A2)`, `=LOWER(A2)` |
| Numbers stored as text | convert | `=VALUE(A2)`; check for currency symbols and thousands separators first |
| Mixed date formats | parse to one real date, display ISO `yyyy-mm-dd` | `=DATEVALUE(A2)`; confirm day/month order with the user |
| Category variants | build a mapping table (variant → canonical) and look it up | `=XLOOKUP(A2, Map!A:A, Map!B:B, A2)` |
| Full name in one column | split into first / last; keep the original | Sheets `SPLIT`, Excel `TEXTSPLIT` or Text to Columns |
| Duplicates | define the key (email, ID), choose the survivor rule, move losers to "removed" | `=COUNTIF($D$2:D2, D2)>1` flags repeats |
| Phone numbers | strip formatting, keep country code, store as text | `=REGEXREPLACE(A2, "[^0-9+]", "")` (Sheets) |
| Invalid emails | flag, don't fix | `=REGEXMATCH(A2, "^[^@\s]+@[^@\s]+\.[^@\s]+$")` (Sheets) |
| Blank required fields | flag for the user; never invent values | conditional formatting |

Prefer a mapping table the user can see and edit over hidden logic.
