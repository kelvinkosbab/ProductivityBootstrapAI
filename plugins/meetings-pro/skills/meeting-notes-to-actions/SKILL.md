---
name: meeting-notes-to-actions
description: Turns meeting notes or a transcript (Google Meet, Teams, Zoom, or handwritten notes) into a clean recap with decisions, action items with owners and due dates, and open questions, plus a ready-to-send follow-up email. Use when the user shares meeting notes or a transcript and asks to summarize the meeting, pull out action items or next steps, write the recap, or send the follow-up.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Meeting notes to actions

## Procedure

1. **Read everything** and identify attendees, date, and the meeting's purpose.
2. **Decisions**: only what was actually agreed. "We should probably…" is not a decision; put it under open questions.
3. **Action items**: one row each with **owner** (a person, never "team"), **task** (starts with a verb), **due date** (as stated, or `[no date]`), and the transcript timestamp or note line it came from. Merge duplicates.
4. **Open questions and parking lot**.
5. **Recap email**: short, to the attendees, with decisions and actions first.

## Output

```
Recap: Website relaunch sync · Dec 6 · Jen, Sam, Priya, you

Decisions
- Launch date: Jan 14 (Jen, 12:04)

Action items
| Owner | Task | Due | Source |
| Sam | Send revised timeline to the group | Dec 8 | 08:15 |
| You | Confirm asset dates with marketing | Dec 9 | 14:30 |

Open questions
- Is the EU site in scope? (no owner yet)
```

Then the follow-up email draft. Send only when the user approves, only to attendees unless they add people.

## Optional with connectors

Offer, don't do: add action items to the user's tasks (Google Tasks, Microsoft To Do, Planner), save the recap to a doc, or append to a running notes doc for a recurring meeting.

## Transcripts

Speaker labels can be wrong; when an owner is ambiguous, write `[owner?]` rather than guess. Leave out small talk and anything sensitive said off-topic (health, HR, personal) unless the user asks for it.
