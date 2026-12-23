# AWS Quick facts (checked December 2026)

## What's in it

| Part | What it does | Status |
|---|---|---|
| Chat and agents | Answers questions and does tasks using connected apps | Available |
| Spaces | Shared collections of files and knowledge for a team or topic | Available |
| Skills | Reusable instructions, same `SKILL.md` format as this project | Available |
| Flows | Multi-step processes with fixed steps, run on demand or on a routine | Available |
| Dashboards (Quick Sight) | Charts and business reports | Available |
| Desktop app | macOS and Windows | Available since September 2026 |
| Browser extension and Microsoft 365 add-ins | Quick inside the browser, Word, Excel, PowerPoint, and Outlook | Available; some parts in preview |
| **Quick Docs** | Shared documents that people and agents edit, with tracked changes and comments | Preview, December 2026, by request, in some regions |
| **Quick Sheets**, **Quick Slides** | Spreadsheets and presentations | Preview planned for January 2027 |

Reports say files can move to and from Word, Excel, and PowerPoint. How well complex files survive isn't documented yet, so test with a copy and keep the original. Don't assume macros or Power Query work in Quick Sheets.

## Plans reported in late November 2026

Free (one person); Plus, $20 per month; Max, $100 per month; and for companies with an AWS account, Essentials $3, Professional $20, and Enterprise $40 per user per month plus a $250 monthly account fee. Plus and Max prices are with yearly billing. These come from press coverage, and AWS hadn't confirmed which plans include Docs, Sheets, and Slides. Check https://aws.amazon.com/quick/pricing/ before anyone decides.

## Connectors for everyday tools

- **Email and calendar**: Gmail, Google Calendar, Microsoft Outlook
- **Files and docs**: Google Drive, Docs, Sheets, Slides; OneDrive, SharePoint, OneNote; Box, Dropbox, Notion, Confluence, Amazon S3
- **Chat and meetings**: Slack, Microsoft Teams, Google Chat, Google Meet, Zoom, Webex
- **Work tracking**: Jira, Asana, Linear, monday.com, Smartsheet, GitHub, ServiceNow
- **Sales and support**: Salesforce, HubSpot, Zendesk, Intercom, Gong
- **Anything else**: a remote MCP server, a REST or OpenAPI service, or Zapier

Full list: https://docs.aws.amazon.com/quick/latest/userguide/supported-integrations.html

MCP limits: remote servers only, 100 tools per connection, 5 minutes per action. After the server adds tools, choose **Sync** on the connector's page.

## Approvals

Always referred to the user, even with Smart Approvals on: sending outside the organization, changing permissions, deleting or overwriting, and payments. Actions a connector owner marked **Always Allow** skip review completely, so check that list. Details: https://docs.aws.amazon.com/quick/latest/userguide/smart-approvals.html

## Reaching Quick from another assistant

In preview, Kiro CLI can read and update the user's Quick documents and spaces, using a server address from their Quick administrator (recipe `aws-quick`). AWS documents only Kiro for this so far.

## Older Amazon workplace apps

| App | Status | Where to go |
|---|---|---|
| Amazon Quick Suite, Amazon Quick | Renamed AWS Quick | Same product |
| Amazon Q Business | Closed to new customers | AWS Quick can reuse an existing Q Business index: https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/qbusiness-availability-change.html |
| Amazon WorkMail | Ends **March 31, 2027** | `workmail-migration-planner` |
| Amazon Chime meetings and chat | Ended February 20, 2026 | Zoom, Teams, Meet, or Webex |
| Amazon WorkDocs | Ended April 25, 2025 | Google Drive, OneDrive, Box, or Dropbox |
