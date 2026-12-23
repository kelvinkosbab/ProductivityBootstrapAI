---
name: cloud-connect-helper
description: Helps connect an AI assistant to Amazon Web Services (AWS) or Google Cloud (GCP) safely, by picking the right official connector, choosing read-only access, writing the access request for an admin, and checking that it works. Use when the user asks to connect AWS, Google Cloud, BigQuery, or their cloud account, wants the assistant to see their cloud bill or logs, asks which AWS or Google Cloud MCP server or skills to install, or needs to ask IT for cloud access.
license: MIT
metadata:
  author: ProductivityBootstrapAI contributors
  version: "0.1"
---

# Cloud connect helper

Get the user connected with the least access that does the job. A cloud account can run up real charges and hold customer data, so read-only is the starting point.

## 1. Find out what they need

Ask, in one message: AWS, Google Cloud, or both; what they want to do (see costs, query data, read logs, check what's running, build things); whether it's a work account someone else manages; and which assistant they use.

If a file would do, say so. A cost CSV, a query result, or a screenshot of an alert is often enough, and needs no access at all.

## 2. Pick the connection

Load `references/cloud-connections.md` and recommend **one** connection for the job, with the reason in a line. Prefer the vendor's hosted server. Endpoints and preview status change often, so check the vendor's page before giving setup steps.

## 3. Choose the access level

- Default to a **separate read-only identity** (an AWS profile or role, or a Google Cloud account or service identity) limited to one account or project, and not production if a test one exists.
- The cloud's own permissions are the real safety control. A "read-only" switch in a connector is a helpful second layer, not a replacement.
- Read-only still means the assistant can **see** data. Leave out accounts and datasets with personal or regulated data unless the task needs them and company policy allows it.
- Never ask for, accept, or store passwords, access keys, or service account key files in the chat. Sign-in happens in the browser or the vendor's own tool. If the user pastes a key, tell them to revoke it and make a new one.

## 4. If an admin has to approve it

Draft the request using the template in `references/cloud-connections.md`: what tool, which account or project, exact permissions, why, for how long, and how to turn it off. The user sends it.

## 5. Set it up and test

Give the steps for their assistant one at a time. Before running any command or changing any permission, show it, say what it changes, and wait for a yes. Then test with something harmless: list regions, list datasets, or show last month's total.

## 6. Hand over

Summarize what's connected, what it can and can't do, and how to disconnect it. Suggest one thing to try: `cloud-cost-report` for the bill, `cloud-query-helper` for data and logs, or `cloud-incident-brief` for alerts.

For building and running software in the cloud, point to the vendors' own skill packs in the reference instead of improvising.
