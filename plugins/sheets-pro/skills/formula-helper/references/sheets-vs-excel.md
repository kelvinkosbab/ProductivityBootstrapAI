# Google Sheets vs Excel: formula differences that bite

| Topic | Google Sheets | Excel 365 | Older Excel (2016/2019) |
|---|---|---|---|
| `XLOOKUP`, `FILTER`, `UNIQUE`, `SORT`, `SEQUENCE`, `LET`, `LAMBDA` | Yes | Yes | No (use `INDEX/MATCH`, helper columns) |
| Dynamic arrays / spilling | Yes | Yes | No (Ctrl+Shift+Enter arrays) |
| `ARRAYFORMULA` | Needed for some array ops | Not a function; arrays spill natively | No |
| `QUERY` (SQL-like) | Yes | No (use `FILTER`, PivotTables, Power Query) | No |
| `IMPORTRANGE`, `IMPORTHTML`, `GOOGLEFINANCE` | Yes | No | No |
| `GOOGLETRANSLATE`, `AI()` style functions | Sheets only | Excel has its own Copilot functions | No |
| `TEXTSPLIT`, `TEXTBEFORE`, `TEXTAFTER` | `SPLIT`, `REGEXEXTRACT` | Yes | No |
| Regex | `REGEXMATCH`, `REGEXEXTRACT`, `REGEXREPLACE` | `REGEXTEST`, `REGEXEXTRACT`, `REGEXREPLACE` (recent builds) | No |
| Structured table refs (`Table1[Amount]`) | Tables exist; refs supported in newer Sheets | Yes | Yes |
| Argument separator | `,` (locale may use `;`) | `,` (locale may use `;`) | same |
| Sheet reference with spaces | `'My Sheet'!A1` | `'My Sheet'!A1` | same |

When giving a formula that only works in one app, say so and offer the portable alternative.

Verify version-specific claims against current Microsoft and Google docs when it matters; both add functions often.
