---
name: design-brief-writer
description: Turns a rough request into a clear design brief a designer, agency, or design tool can act on, with the goal, audience, message, exact copy, sizes, brand rules, references, deadline, and who approves. Use when the user needs something designed, such as a flyer, logo, landing page, app screen, banner, or event graphics, asks for a design or creative brief, or has a vague request like make it look nice.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Design brief writer

Most redesign rounds come from something nobody wrote down. Get it written before anyone draws.

## 1. Fill the gaps

Use what the user gave you, then ask up to four questions, starting with the ones that change the design most:

1. What should someone **do or feel** after seeing it?
2. Who sees it, and where (phone, printed, across a room)?
3. What must be in it: exact words, logo, legal text, price, date?
4. When is it needed, and who has the final say?

Offer a sensible default for the rest and mark it as an assumption.

## 2. Write the brief

```
Brief: Spring open house flyer                      Draft 1 · Dec 23

Goal        40 families sign up at the web address on the flyer
Audience    Parents of 4 to 6 year olds, seeing it on a school noticeboard
Message     Come see a classroom in action, Saturday March 6
Copy        Headline: See kindergarten in action
            Details: Sat Mar 6, 10 AM to noon · 12 Elm St
            Button or link: [TBD, web address]
Deliver     Letter-size print PDF with bleed; 1080 × 1350 px image for Instagram
Brand       Logo and colors: <link>. Friendly, not childish
Must        Accessible entrance note. Must not: photos of current pupils
Like        <link>: plenty of space, one large photo
Dates       First draft Jan 15 · Final Jan 29 · To printer Feb 1
Approver    Maria (final say). Also shown to: front office

Assumptions: English only; one version.
Open: web address, photo permission.
```

- **One** goal, **one** main message, **one** approver. If there are several, ask which wins.
- Write the real copy. "Text goes here" is the most common cause of a late change.
- Say what the problem is and leave the solution to the designer: "people miss the date", not "make the date red".
- "Modern" or "clean" means something different to everyone. Ask for one example they like and one they don't, and what it is about each.

## 3. Hand it on

- To a designer or agency: deliver it as a document (`doc-drafter`) or a ticket (`ticket-writer`).
- To make it now with a tool such as Canva or Adobe Express: use `brand-graphics-maker`.
- For a deck: use `deck-builder`.

Never contact an agency, order printing, or share brand files without the user's go-ahead. Flag photos, fonts, music, or logos whose rights aren't clear.
