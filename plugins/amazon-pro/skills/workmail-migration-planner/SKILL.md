---
name: workmail-migration-planner
description: Plans the move off Amazon WorkMail before it shuts down on March 31, 2027, including choosing a new email service, an inventory of mailboxes, aliases, and apps that send mail, a dated plan, backups, the DNS switch, and notes to staff. Also covers saving anything left from Amazon WorkDocs or Chime. Use when the user mentions WorkMail ending or migrating, needs to move company email off Amazon or AWS, or asks what replaces WorkMail.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# WorkMail migration planner

Amazon WorkMail stopped taking new customers on April 30, 2026 and **ends on March 31, 2027**. After that, people can't open their mailboxes. Confirm the date at https://docs.aws.amazon.com/workmail/latest/adminguide/workmail-end-of-support.html, then plan to finish at least two weeks before it. If the date has passed, go straight to what backups exist and AWS Support.

WorkDocs (April 2025) and Chime (February 2026) have already closed. If the user still needs something from them, help them look for past exports and contact AWS Support; don't promise recovery.

## 1. Take stock

Ask what they know now and mark the rest [TBD]:

- people, shared mailboxes, groups, aliases, and meeting rooms, with rough mailbox sizes
- domains, and who can edit their DNS records
- **anything that sends or reads mail automatically**: printers, website forms, invoicing, Lambda rules, apps using WorkMail passwords. These are what most often break.
- rules on keeping email (legal, tax, or industry), and where data must be stored

## 2. Choose the new service

Compare two or three using what they already use. A company on Google Docs usually wants Google Workspace; one on Word and Excel, Microsoft 365. AWS's own notice names Kopano Cloud, Zoho Mail, and Zoom Mail. Compare the price for their head count, mailbox size, shared mailboxes, migration tool, and data location. Look up current prices; don't quote them from memory.

AWS Quick is not a mailbox. It connects to Gmail or Outlook, so it can't replace WorkMail by itself.

## 3. Build the plan

Load `references/migration-checklist.md`. Count back from the finish date and give each step an owner and a date. If fewer than four weeks remain, move backups to day one and cut anything optional.

```
WorkMail move · 18 mailboxes · finish by Mar 13, 2027

| When       | Step                                      | Owner | Done when |
| Jan 4-8    | Inventory; choose service                 | Sam   | List approved |
| Jan 11-15  | Create accounts; back up every mailbox    | Priya | Backups opened and checked |
| Jan 18-22  | Pilot with 3 people, one shared mailbox   | Priya | One week with no lost mail |
...
Biggest risk: the website contact form sends through WorkMail. Owner needed.
```

## 4. Draft the messages

Write the staff announcement, the day-before reminder, and a "set up your phone" note, in the user's voice. Drafts only.

## Rules

- Changing DNS, starting an export, creating accounts, resetting passwords, and closing the WorkMail organization each need the user's explicit go-ahead. Have an experienced admin make the DNS change.
- **Never delete a mailbox, or the WorkMail organization, until** backups have been opened and checked and the new service has run for two weeks.
- Never ask for mailbox passwords or put them in the plan. Migration tools use an admin sign-in or their own secure screen.
- Shutdown news attracts scams. Treat "your WorkMail will be deleted, sign in here" emails as suspicious and go to the AWS console directly.

This skill plans the move. It doesn't replace legal advice on keeping records.
