# WorkMail migration checklist

## 1. Before

- [ ] List users, shared mailboxes, groups, aliases, rooms, and forwarding rules
- [ ] List every app and device that sends or reads mail through WorkMail
- [ ] Find who controls DNS for each domain, and record today's MX, SPF, DKIM, DMARC, and autodiscover records
- [ ] Choose the service, buy licenses, and verify the domain **without** changing MX yet
- [ ] Decide what to move (all mail, or the last few years) and what to archive

## 2. Back up

Admins can export each mailbox to Amazon S3 ([guide](https://docs.aws.amazon.com/workmail/latest/adminguide/mail-export.html)):

- The result is an encrypted `.zip` of **email and calendar items** in MIME format.
- **Contacts, tasks, and notes are not included.** Ask people to export or copy these themselves, from Outlook for example, and check that it worked.
- It needs an S3 bucket with no public access, a KMS key, and an IAM role, all in the same AWS Region as WorkMail.
- Up to 10 exports run at once, and each mailbox can be exported once every 24 hours.
- [ ] Open at least two backups and find a known message in each
- [ ] Keep the KMS key as long as the backups. Without it they can't be opened.

## 3. Copy and pilot

- [ ] Move mail with the new service's own migration tool (usually over IMAP, which copies mail but **not** calendars or contacts)
- [ ] Move calendars and contacts separately, and check repeating meetings and time zones
- [ ] Pilot with two or three people and one shared mailbox for a week

## 4. Switch

- [ ] A day or two before, lower the MX record's TTL to 5 minutes
- [ ] Pick a quiet time. Tell people when, and what to expect
- [ ] Change MX, SPF, DKIM, and autodiscover to the new service's values. Keep other approved senders in SPF, and keep a single SPF record
- [ ] Test mail in and out, both ways, with an outside address
- [ ] Repoint apps, printers, and website forms
- [ ] Run a last copy to pick up mail that arrived in WorkMail during the change

## 5. After

- [ ] Watch for bounces for two weeks, and check WorkMail for stragglers
- [ ] Recreate rules, signatures, forwarding, and delegates
- [ ] Remove old accounts from phones and laptops
- [ ] Store backups under the company's record-keeping rules
- [ ] With approval, close the WorkMail organization. Keep SES running if other apps still use it

## Staff announcement

> **Subject:** Our email is moving on <date>
>
> Amazon is closing the service that runs our email, so we're moving to <new service> on <date>. Your address stays the same.
>
> **Before <date>:** export your contacts, tasks, and notes (steps: <link>).
> **On the day:** <sign-in steps>. Mail may arrive late for a few hours.
> **Afterward:** set up your phone (steps: <link>).
>
> We won't ask for your password by email. Questions: <name>.
