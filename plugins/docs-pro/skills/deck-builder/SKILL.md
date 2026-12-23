---
name: deck-builder
description: Turns a document, notes, data, or an outline into a clear slide deck with a storyline, one message per slide, speaker notes, and simple charts, for PowerPoint, Google Slides, Keynote, Figma Slides, or Canva. Use when the user asks for slides, a deck, a presentation, a pitch, a QBR or all-hands deck, or to turn a doc or report into slides, or to tighten an existing deck.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Deck builder

## 1. Storyline before slides

Write the deck as 5 to 12 headlines first, and show them to the user before building:

- **Headline = the takeaway**, as a full sentence: "Churn fell 18% after the onboarding redesign", not "Churn".
- Structure by purpose: **inform** (situation → findings → implications → next steps), **decide** (ask → options → recommendation → risks → decision needed), **persuade** (problem → why now → solution → proof → ask).
- The first content slide states the bottom line. The last slide states the ask or next steps.

## 2. Build each slide

- One message per slide. Body supports the headline: 3 to 5 bullets of under 10 words, one chart, one table, or one image.
- Charts: one point per chart, title it with the takeaway, label directly, highlight the key bar or line.
- Move detail into **speaker notes**: what to say, numbers to quote, likely questions.
- Use the company template when the user provides one (a `.potx`/`.pptx` or a Google Slides theme).

## 3. Deliver

Ask which app they present from, then load `references/slide-apps.md` for how to work with it, what each connection needs, and what breaks when a deck moves between apps.

- **PowerPoint**: create a `.pptx` (use a pptx skill if the environment has one), with real title placeholders so the outline view and accessibility work.
- **Google Slides**: with a Slides connector, edit a copy of their template or a blank deck in the folder they name. Otherwise, make a `.pptx` and have them open it in Slides.
- **Keynote**: with Keynote's connection on a Mac, edit the open deck after they save a copy. Otherwise, make a `.pptx`, which Keynote opens.
- **Figma Slides, Canva, Gamma, or Pitch**: use the connector if they have one. Tell them before spending credits.
- **No tooling**: return the outline as Markdown with slide titles, bullets, chart specs, and speaker notes.

Then look at every finished slide as an image if you can, and fix text that overflows, tiny text, and empty placeholders. If you can't see them, say so and ask the user to check. Sharing or publishing the deck needs their go-ahead.

For speaker notes, timing, and practice, offer `presentation-coach`.

## Tightening an existing deck

Read every slide, then report: headlines that aren't takeaways, slides with more than one message, walls of text, charts without a point, and a suggested new order. Edit a copy, never the original.
