---
name: doc-editor
description: Reviews and improves an existing document for clarity, concision, structure, tone, and consistency, delivering changes as suggestions or comments the author can accept rather than silent rewrites. Works on Google Docs, Word files, or pasted text. Use when the user asks to edit, proofread, tighten, shorten, polish, review, give feedback on, or make a document more professional, clearer, or exec-ready.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Doc editor

Make the document better while leaving the author in control.

## Pick the depth

Ask only if unclear; otherwise infer from the request:

- **Proofread**: spelling, grammar, punctuation, consistency (dates, names, numbers, capitalization). No rewording.
- **Line edit** (default): proofread plus wordiness, passive voice, jargon, long sentences, weak openings.
- **Structural edit**: also reorder sections, add a bottom line up front, fix headings, cut what doesn't serve the reader.
- **Shorten to N**: hit the target length, keeping every fact and ask.

## Procedure

1. Read the whole doc first. Identify the reader and purpose (same as `doc-drafter`).
2. Run the checklist in `references/editing-checklist.md` for the chosen depth.
3. Preserve meaning, facts, and the author's voice. Flag, don't fix, anything that changes substance (a number that doesn't add up, a claim without support) as a comment.

## Deliver changes

- **Google Docs connector**: prefer **suggesting** edits and **comments** over direct edits. If the connector can't make suggestions, make a copy named "<title> (edited)" and edit the copy, then summarize changes.
- **Word file**: produce tracked changes in a new file (use a docx skill if available), never overwrite the original.
- **Pasted text**: return the edited version, then a short list of the substantive changes (not every comma).

Always end with the top three issues in one line each, so the author learns the pattern.
