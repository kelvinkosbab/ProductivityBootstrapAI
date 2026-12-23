# Cloud connections (checked December 2026)

## Which one to use

| The user wants to | AWS | Google Cloud |
|---|---|---|
| Understand the bill | AWS Billing and Cost Management MCP server (runs on the user's computer) | A billing export in BigQuery through the BigQuery server; or App Optimize (preview) for one project's spend |
| Query data | AWS MCP Server (Athena, Redshift, and other AWS APIs) | BigQuery MCP server |
| Read logs and alerts | AWS MCP Server (CloudWatch) | Cloud Logging, Cloud Monitoring, and Error Reporting servers |
| Look up documentation | AWS MCP Server (works without an AWS sign-in through the local proxy's `--skip-auth`) | Developer Knowledge server |
| Do anything the command line can | AWS MCP Server | Google Cloud CLI server (preview; it can change and delete things) |
| Build software | Agent Toolkit for AWS plugins and skills | `google/skills` |

## AWS

- **AWS MCP Server**: `https://aws-mcp.us-east-1.api.aws/mcp`, also in seven other regions.
  - *Browser sign-in (OAuth)*: easiest. Someone with admin rights attaches the `AWSMCPSignInOAuthAccessPolicy` managed policy to the user's role first. Some apps need `?oauth=initialize` at the end of the address.
  - *Local proxy*: `uvx mcp-proxy-for-aws-cli@latest <address> --profile <profile>`. Needed for several accounts at once or for `--read-only`, which hides any tool not marked read-only, so some lookups may disappear too.
  - Remove the older `aws-api-mcp-server` and `aws-knowledge-mcp-server` entries first; they conflict.
- **Read-only starting point**: the `ViewOnlyAccess` managed policy for what exists, plus `AWSBillingReadOnlyAccess` for costs or `CloudWatchLogsReadOnlyAccess` for logs. The broader `ReadOnlyAccess` can also read the contents of stored files.
- Admins can write rules that apply only to assistant traffic with the `aws:ViaAWSMCPService` condition key.
- **Billing server**: `uvx awslabs.billing-cost-management-mcp-server@latest` with an AWS profile. It replaces the older Cost Explorer server.
- **Vendor skills**: `/plugin install aws-core@claude-plugins-official` in Claude Code, or see github.com/aws/agent-toolkit-for-aws for Codex, Cursor, Kiro, and others.

Guides: https://docs.aws.amazon.com/agent-toolkit/latest/userguide/getting-started-aws-mcp-server.html

## Google Cloud

- One hosted server per product. Common ones:
  - BigQuery `https://bigquery.googleapis.com/mcp`
  - Cloud Logging `https://logging.googleapis.com/mcp`
  - Cloud Monitoring `https://monitoring.googleapis.com/mcp`
  - Error Reporting `https://clouderrorreporting.googleapis.com/mcp`
  - Cloud Storage `https://storage.googleapis.com/storage/mcp`
  - App Optimize (preview) `https://appoptimize.googleapis.com/mcp`
- **Access**: `roles/mcp.toolUser` on the project, plus the product's viewer role. For BigQuery: `roles/bigquery.jobUser` and `roles/bigquery.dataViewer` on just the datasets needed.
- **Sign-in**: apps such as Claude and ChatGPT need an OAuth client (type: Web application) made in the Google Cloud console, with that app's redirect address. The client secret goes into the assistant's connector settings, never into the chat.
- **Block changes**: admins can add an IAM deny policy that stops every tool not marked read-only. Tools still show up in the list; calls to them fail.
- The **Cloud Billing** server covers accounts and list prices, not what was actually spent.
- **Vendor skills**: `npx skills add google/skills`, then choose the few that fit.

Guides: https://docs.cloud.google.com/mcp/supported-products and https://docs.cloud.google.com/mcp/prevent-read-write-tool-use

## Access request template

> **Subject:** Read-only <AWS / Google Cloud> access for my AI assistant
>
> Hi <name>, I'd like to connect <assistant> to <account or project> using <official connector, with link>.
>
> - **What for:** <for example, a monthly cost summary>
> - **Access needed:** <exact policies or roles>, read-only, limited to <account, project, or dataset>
> - **It will not be able to:** create, change, or delete anything
> - **Data it can see:** <for example, billing totals only>
> - **How long:** until <date>
> - **To turn it off:** remove <role, policy, or OAuth client>
>
> Is this OK under our AI and data policies, or is there an approved way you'd prefer?
