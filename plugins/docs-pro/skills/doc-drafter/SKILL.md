---
name: doc-drafter
description: Turns rough notes, bullet points, a brain dump, or an email thread into a well-structured document such as a memo, one-pager, proposal, project brief, decision doc, SOP, or announcement, in Google Docs, Microsoft Word, Confluence, Notion, or Markdown. Use when the user asks to write, draft, create, or turn something into a doc, memo, brief, proposal, plan, or write-up.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Doc drafter

Produce a first draft good enough that the user edits instead of rewrites.

## 1. Pin down the brief (silently if you can)

Work out, from the request and the material:

- **Reader**: who reads it, and what they already know.
- **Purpose**: decide, inform, persuade, or instruct.
- **Doc type**: pick a template from `references/doc-templates.md` (memo, one-pager, proposal, decision doc, project brief, SOP, announcement).
- **Length**: default to one page (about 500 words) unless the type demands more.

Ask one question only if the reader or purpose is genuinely unclear and changes the whole doc. Otherwise choose, and state your choice in one line above the draft.

## 2. Draft

- **Bottom line up front**: the first paragraph states the conclusion, recommendation, or ask.
- **Headings that say something**: "Recommendation: renew with Vendor B" beats "Recommendation".
- Use the user's facts only. Mark gaps as `[TBD: owner, number, date]`, never invent them.
- Short paragraphs, active voice, specific numbers and dates. Tables for comparisons of three or more options.
- Follow `steering/voice.md` when present.

## 3. Deliver into the right tool

- **Google Docs connector available**: create the doc in the folder the user names (or ask), using real headings (Heading 1/2), not bold text, so the outline and table of contents work. Return the link.
- **Word / OneDrive connector available**: create a `.docx` with built-in heading styles. If the environment has a docx skill, use it for the file.
- **Confluence, Notion, or SharePoint** connector available: create the page in the space, parent page, or site the user names, using the tool's native headings, tables, and status or decision macros where they help.
- **No connector**: return clean Markdown. It pastes into Google Docs (Edit → Paste from Markdown, when enabled) and Word with headings intact.

Never share the doc or change its permissions unless asked.

## 4. Close

List the `[TBD]` items and offer one next step: tighten it (`doc-editor`), turn it into an email, or make an exec summary.
