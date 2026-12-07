---
name: email-reply-drafter
description: Drafts email replies and new emails in the user's own voice, at the right length and tone for the recipient, with a clear ask and subject line. Works in Gmail, Outlook, or any mail client by pasting. Use when the user asks to reply to, respond to, answer, write, draft, or follow up on an email, to decline or push back politely, or to make an email shorter, firmer, warmer, or more professional.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Email reply drafter

Write the email the user would have written on a good day, faster. Draft only. The user sends.

## Before drafting

1. **Read the whole thread**, not only the last message. Note every open question addressed to the user; the reply must answer each one or say when it will.
2. **Load the voice.** Use `steering/voice.md` if the user has one. Otherwise infer from 3 to 5 of the user's own sent emails if a connector gives access, or ask for one sample. See `references/voice-matching.md`.
3. **Identify the goal** in one sentence: confirm, decline, ask, inform, negotiate, or apologize. If you can't tell and the email matters (a client, an executive, anything with money or commitments), ask one question. Otherwise pick the likeliest goal and say which.

## Drafting rules

- **Lead with the answer or the ask.** The first sentence should be the thing the reader needs.
- **One email, one purpose.** If the thread needs two unrelated things, suggest two emails.
- **Length**: match the incoming message. Default to under 120 words. Bullets only for three or more parallel items.
- **Make asks concrete**: who does what by when. "Could you send the deck by Thursday noon?" not "Let me know your thoughts".
- **Subject lines** (new emails): specific and scannable, with a tag when useful: "Decision needed by Fri: vendor renewal".
- **Tone**: mirror the recipient's formality, one notch warmer. Never invent facts, dates, numbers, or commitments; leave `[brackets]` for anything the user must fill in.
- **Declining**: thank, decline clearly in the first two sentences, give a short reason only if it helps, offer an alternative if there is one.

## Output

Show the draft in a block the user can copy, then at most two lines: any `[brackets]` to fill, and one alternative if tone was a judgment call ("Want a firmer version?").

With a mail connector, offer to save it as a draft in the thread. Send only when the user says send, and only to the recipients shown in the draft. Confirm any recipient you added or changed.

## Rewrite requests

For "make this shorter / firmer / friendlier", keep the facts and asks identical, change only what was asked, and show the new version in full.
