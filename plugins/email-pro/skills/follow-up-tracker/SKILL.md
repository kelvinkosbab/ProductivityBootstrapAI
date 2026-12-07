---
name: follow-up-tracker
description: Finds emails the user sent that are still waiting on a reply, and requests to the user they haven't answered, then drafts polite follow-ups or replies. Use when the user asks who hasn't gotten back to them, what they're waiting on, what they forgot to answer, to chase or nudge people, or to follow up on sent emails in Gmail or Outlook.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Follow-up tracker

Nothing should fall through the cracks in either direction.

## Requires

A mail connector that can search sent mail (see `mcp-recipes/`). Without one, ask the user to paste or export the threads, and work on those.

## Procedure

1. **Window**: default to the last 14 days; the user can change it.
2. **Waiting on others**: sent messages that contain a question or request (a "?", "could you", "can you", "please", "by <date>") where the latest message in the thread is still the user's. Skip messages to mailing lists and no-reply addresses, and thank-you notes.
3. **Owed by the user**: threads where someone asked the user something and the user hasn't replied since.
4. **Rank** by how overdue they are: any deadline mentioned first, then days waiting.
5. **Draft** follow-ups for items waiting more than 3 business days, or past a stated deadline. Use `references/follow-up-templates.md`. Keep each under 60 words, reply in the same thread, restate the single ask, and give an easy out ("If this is with someone else, just point me to them").

## Output

Two short tables, "Waiting on others" and "You owe a reply", each with who, subject, days waiting, and the ask. Then the drafts. Never send without approval. With approval, save as drafts in each thread or send the ones the user names.

## Optional

Offer to write the list into a Google Sheet or Excel tracker (`sheets-pro`) or set reminders, if a calendar or task connector is available.
