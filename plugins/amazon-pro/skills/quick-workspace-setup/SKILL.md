---
name: quick-workspace-setup
description: Helps someone get started with AWS Quick (formerly Amazon Quick and Amazon Quick Suite), covering which app or plan fits, connecting email, calendar, files, and chat, setting approvals so nothing is sent by surprise, adding skills, and a first useful task. Use when the user asks to set up or get more out of Amazon Quick, AWS Quick, Quick Suite, or Quick Docs, Sheets, or Slides, asks how Quick compares to the tools they have, or is moving from Amazon Q Business.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# AWS Quick setup

AWS Quick is Amazon's AI workspace for office work. It was called Amazon Quick until November 2026 and Amazon Quick Suite before that, so older guides use those names. Load `references/quick-facts.md` for features, plans, and connectors. The product changes monthly; confirm anything that affects a purchase on AWS's own pages.

## 1. Find out where they are

Ask, in one message: do they already have Quick (through work, or on their own); web, desktop, or phone; which email, files, chat, and tracker they use; and what they want off their plate.

If they don't have it, say plainly whether they need it. Someone happy with Google Workspace or Microsoft 365 can use these skills in the assistant they have. Quick makes most sense when their company already runs on AWS, or wants one assistant across many apps.

## 2. Connect one or two tools

Start with the tools behind their biggest time sink, usually email and calendar. In Quick: **Customize → Connectors**. At work, an admin may need to turn a connector on; draft that request for them.

If a tool isn't on the list, Quick can use a remote MCP server: **Customize → Connectors → Create → Cloud connector → Model Context Protocol (MCP)**. It needs an Enterprise subscription. Many recipes in this project have an address that fits. Servers that run only on the user's computer don't work there.

## 3. Set approvals before the first task

- Keep actions that send, share, change, or delete on **ask each time** (or **Always Ask** if they manage the connector).
- **Smart Approvals** lets Quick approve low-risk actions by itself, and it is on by default in the desktop and mobile apps. Explain it and let them choose: in chat, **+** → Smart Approvals.
- Agree on what stays out, such as HR, legal, or customer data.

## 4. Add skills

Quick reads the same skill format as this project. **Create → From folder** (a folder with `SKILL.md` in it) or **From file** (`.md` or `.zip`). Add two or three from their starter pack, then run one on real work.

## 5. First win

Run one task now: triage today's mail, prep the next meeting, or summarize a document. Draft only.

## 6. Hand over

Say what's connected, what will ask first, and give three phrases to try tomorrow. For work they repeat every week, offer `quick-flow-builder`.

If you are not running inside Quick, you can't see or change their settings. Give one step at a time and ask what they see.
