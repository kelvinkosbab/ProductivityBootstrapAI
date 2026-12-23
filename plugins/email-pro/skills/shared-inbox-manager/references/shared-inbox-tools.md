# Shared inbox tools (checked December 2026)

| Tool | Connection | An assistant can | Do by hand |
|---|---|---|---|
| **Front** | Official (recipe `front`) | Search, read, draft, assign, tag, change status, comment; send if allowed | Nothing, but leave sending off |
| **Missive** | Official (recipe `missive`); Productive or Business plan | Search, read, look up contacts, draft; send if allowed | Assign and close |
| **Help Scout** | Official (recipe `help-scout`) | Search, read, see saved replies and reports. Read-only for new connections | Paste replies, assign, tag, close |
| **Spark** shared inboxes | Official (recipe `spark-mail`); changes need Spark Pro | Read; draft, assign, mark done with Triage access | Sending, if left off |
| **Gmail delegated mailbox or Google Group** | The Gmail connector shows the signed-in account, which may not include the shared one | Read mail that also reaches the user's own inbox | Assign with labels, or in Google Groups' collaborative inbox |
| **Outlook shared mailbox** | Depends on the connector and admin settings (recipe `microsoft-365-softeria` supports shared mailboxes in org mode) | Read and draft where access is granted | Assign with categories |
| **Zendesk, Intercom, others** | Check the vendor's own connector | Varies | Export or paste a list |

## If there's no owner field

Plain Gmail and Outlook have no owner or status. Suggest one light system and keep to it:

- Labels or categories: `Owner: Sam`, `Waiting: customer`, `Waiting: team`
- Rule: whoever adds their name replies. No name after two hours means anyone can take it.

Past about 50 conversations a day or four people, a shared inbox tool usually pays off.

## Pasted list format

Ask for: sender, subject, date of the customer's last message, who wrote last, owner, status. Without "who wrote last", you can't tell overdue from waiting; ask for it first.

## Reply starters

**First reply, no answer yet**
> Thanks for writing. I'm checking this with our <team> and will get back to you by <day and time>.

**Late reply**
> Sorry for the wait. <Answer.> <Next step.>

**Outside policy**
> Thanks for explaining. Our policy is <policy>, so I can't <request>. What I can do is <option>.

**Identity check**
> To protect your account, I can't change that by email. Please <approved way to verify>.
