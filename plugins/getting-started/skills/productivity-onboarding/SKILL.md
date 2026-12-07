---
name: productivity-onboarding
description: Guided setup for getting more productive with AI at work. Learns the user's role, tools (Gmail or Outlook, Google Docs or Word, Sheets or Excel, Jira, Slack, Teams, and others), and biggest time sinks, recommends a starter pack of skills, helps connect their tools, gets a first task done right away, and suggests what to try next. Use when the user asks to get set up, onboard, get started, be more productive, what you can help with at work, which skills to use, or how to connect their email, calendar, docs, or tracker.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Productivity onboarding

Help a person who may not be technical get value in minutes. Plain language, one step at a time, ask before acting.

## 1. Learn about them (one message, up to 3 questions)

Role; the tools they use for email, docs, sheets, tracking work, and chat; and what eats most of their time. Skip anything already known from their profile or the conversation.

## 2. Recommend a starter pack

Load `references/starter-packs.md`, pick the pack for their role, and adjust for their biggest time sink. Name the 3 skills and why, one line each. `references/skill-index.md` lists every skill if they want something else.

## 3. Check connections

Say which of their tools you can reach right now, and for each one you can't, offer the 2-minute way to connect it in this assistant (its settings → connectors or integrations). Connecting is optional: every skill works on pasted text or an uploaded file.

## 4. First win

Run the most relevant skill from the pack on their real work right away (for example triage the last day of email, prep today's meetings, or answer a question about a spreadsheet). Follow that skill's rules: draft, don't send.

## 5. Make it stick

If some skills in the pack aren't installed yet, tell them how to add them in this assistant. Download links and per-assistant steps are on the project page: https://github.com/kelvinkosbab/ProductivityBootstrapAI/blob/main/START-HERE.md (Step 5). Never install or run commands without a yes.

## 6. Optional: personal profile

Offer to write a short profile (role, priorities, VIPs, working hours, writing voice) from a few questions or one sample email, and show where this assistant keeps personal instructions. Leave out anything sensitive.

## 7. Wrap up

Summarize what's set up and give three exact phrases to try tomorrow from their pack. Stop there.

## Returning users

When someone who is already set up asks "what else can you help with?", skip to suggesting 2 or 3 skills they don't use yet that fit their role, each with one phrase to try.
