# Figma and Sketch guide (checked December 2026)

## Connect Figma

- Use Figma's official server, `https://mcp.figma.com/mcp` (recipe `figma`). Only assistants listed in Figma's MCP catalog can connect. On Organization and Enterprise plans an admin may need to approve yours first.
- Copy a link to one frame: right-click it → Copy link to selection. Links to a whole file are slow and vague.

## What each seat allows

| Seat | Reading through the connector | Writing |
|---|---|---|
| View or Collab, any plan | 20 calls a month | Not to shared files |
| Dev, paid plans | 200 a day (600 on Enterprise) | Drafts only |
| Full, paid plans | 5,000 a day or more | Yes |

Figma can change these: https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/. Writing is free during the beta and is expected to become a paid, usage-based feature.

Branches need an Organization or Enterprise plan; on other plans, duplicate the file.

With a small allowance: ask for one frame, get everything in one go, and keep notes instead of reading it again. A screenshot pasted by the user costs nothing.

## What it can read and do

| Need | Works in |
|---|---|
| Layout, styles, and starter code for a frame | Design, Make |
| Variables, components, design system search | Design |
| Screenshot, comments, downloaded images | Design, FigJam, Slides |
| Read a whiteboard | FigJam |
| Create or edit content | Design, FigJam, Slides |

## Helpful prompts for the user

- "List the screens in this frame and what's missing from each."
- "Pull every piece of text from this frame into a table."
- "Which components here aren't from our library?"

## Sketch

Sketch has its own server that runs on the Mac (recipe `sketch`): press ⌘K, type MCP, and choose Start MCP Server. It isn't in the Mac App Store version. It can change open documents, so save a version first.

## Penpot and others

Penpot has an official server in its main project: https://github.com/penpot/penpot/tree/develop/mcp. For other tools, export a PDF or PNG.
