# Slide apps (checked December 2026)

| App | Best way to work | Notes |
|---|---|---|
| **PowerPoint, inside the app** | An add-in: Microsoft Copilot, Claude for PowerPoint, or ChatGPT for PowerPoint (beta) | Add-ins read the open deck and its template. Skills can be used in the Claude and ChatGPT add-ins |
| **PowerPoint, as a file** | Create a `.pptx` with a pptx skill or library | Works in every assistant that can make files. Opens in Google Slides and Keynote too |
| **PowerPoint, through Microsoft 365** | Work IQ's Office document tools (preview; recipe `microsoft-work-iq`) | Creates and edits Word, Excel, and PowerPoint files from a description. An admin must enable Work IQ. Don't repeat a request that timed out: check for the file first |
| **Google Slides** | Google's Slides server (developer preview; recipe `google-workspace-official`), or upload a `.pptx` to Drive and open it as Slides | The server edits an **existing** deck. To start one, make a blank deck or a copy of the template first, then give its link |
| **Keynote on Mac** | Keynote's own connection for outside assistants (recipe `keynote`) | Needs Keynote 16, macOS 27, and an Apple Creator Studio subscription. Otherwise, open a `.pptx` in Keynote |
| **Keynote on iPhone, iPad, or iCloud** | Open a `.pptx` | No outside assistant connection |
| **Figma Slides** | Figma's server (recipe `figma`) | Good when the brand lives in Figma |
| **Canva** | Canva's server (recipe `canva`) | Exports `.pptx`. Brand templates need Pro or above |
| **Gamma**, **Pitch** | Their own servers (recipes `gamma`, `pitch`) | Fast first drafts. Gamma exports `.pptx` and PDF, and uses credits |
| **AWS Quick Slides** | Preview planned for January 2027 | Use a `.pptx` for now |

## Moving between apps

A `.pptx` is the safest common format, but check the copy after opening it elsewhere:

- **Fonts** are swapped when the other app doesn't have them. Use Arial, Georgia, or the company font installed on both.
- **Animations and transitions** often change or vanish. Keynote's Magic Move and PowerPoint's Morph don't carry over reliably.
- **Charts** may turn into pictures. Keep the source data with the deck.
- **Speaker notes** usually survive, but check them.
- **Video and audio** may need to be added again.

## Templates

- PowerPoint: use the slide master's layouts and placeholders, not loose text boxes, so theme changes and screen readers work.
- Google Slides: copy the company template file, then edit the copy. "Import theme" brings colors and fonts, not example slides.
- Keynote: start from the company theme (`.kth`), if there is one.

## Final check in the app

Open it and look at every slide: text that runs off the slide, tiny text (under 18 pt), stretched logos, empty placeholders, missing alt text, wrong slide numbers. An assistant's "done" doesn't replace this look.
