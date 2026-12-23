# Email clients: search syntax and connection options

Use the right search syntax for the user's client when proposing searches, filters, or rules.

| Client | Connect an assistant | Search examples |
|---|---|---|
| **Gmail** | Built-in Gmail connectors (Claude, ChatGPT, Gemini); Google's Gmail MCP; community Workspace MCP | `is:unread in:inbox newer_than:1d` · `from:dana has:attachment` · `older_than:3d in:sent -in:chats` · `category:promotions` |
| **Outlook (new, classic, web)** | Built-in Microsoft 365 connectors (Claude, ChatGPT, Copilot); Microsoft Work IQ MCP; community Graph MCP | `isread:no received:yesterday` · `from:dana hasattachments:yes` · `subject:"Q3 budget"` · `received>=2026-12-01` |
| **Apple Mail** | No official MCP; use pasted text, exported `.eml`/`.mbox`, or the account's own provider (iCloud via IMAP, Gmail, Exchange) | Smart Mailboxes: "Message is unread" + "Date received is today" |
| **Fastmail** | Official Fastmail MCP (`api.fastmail.com/mcp`) | `is:unread in:inbox after:yesterday` · `from:dana has:attachment` |
| **Proton Mail** | No hosted MCP; Proton Mail Bridge exposes IMAP locally for desktop tools | `is:unread`, sender/subject filters in the search bar |
| **Amazon WorkMail** | IMAP or paste/export. The service ends March 31, 2027; see `workmail-migration-planner` | client search bar |
| **Yahoo Mail, iCloud Mail, others** | IMAP with an app-specific password through a local IMAP MCP server, or paste/export | client search bar |
| **Superhuman, Spark, Thunderbird** | Use the underlying Gmail/Outlook/IMAP account's connector | client search bar; Thunderbird supports saved searches |

Rules and filters:
- **Gmail**: Settings → Filters and blocked addresses; filters use the search syntax above.
- **Outlook**: Settings → Mail → Rules (new Outlook/web) or Home → Rules (classic).
- **Apple Mail**: Settings → Rules.

Never create or change rules or filters without approval, and never set up forwarding to an external address: it is a common way data leaks out.
