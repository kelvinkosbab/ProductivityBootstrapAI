# Where cost data lives

## AWS

| Source | Good for | How |
|---|---|---|
| Cost Explorer (no setup) | Monthly and daily spend by service, account, region, or tag | Billing and Cost Management → Cost Explorer → set dates, group by Service → **Download as CSV** |
| Bills page | The exact invoice amount | Billing and Cost Management → Bills |
| Billing and Cost Management MCP server | The same data by asking, plus budgets, anomalies, and saving suggestions | Recipe `aws-billing-cost-management` |
| Data Exports (CUR 2.0) with Athena | Line-by-line detail | Needs an export set up by an admin |

Notes
- **Unblended** is what was charged, when it was charged. **Amortized** spreads upfront commitments over their term; use it to compare months when the company has Savings Plans or Reserved Instances.
- Each Cost Explorer API request costs $0.01. The console is free.
- Cost data refreshes at least once a day, and the current month stays an estimate until the bill is final.
- Tags appear only from the date someone turned them on as cost allocation tags.

Athena, top services for one month (CUR 2.0; the table name is the user's own):

```sql
SELECT line_item_product_code AS service,
       ROUND(SUM(line_item_unblended_cost), 2) AS cost
FROM   my_cur_table
WHERE  billing_period = '2026-11'
GROUP  BY line_item_product_code
ORDER  BY cost DESC
LIMIT  15;
```

## Google Cloud

| Source | Good for | How |
|---|---|---|
| Billing reports (no setup) | Monthly and daily spend by project, service, or label | Billing → Reports → group by Service → **Download CSV** |
| Cost table | Matching the invoice | Billing → Cost table |
| BigQuery billing export | Detail, trends, and spend by label | Billing → Billing export. History mostly starts when it is turned on, so turn it on early |
| App Optimize MCP server (preview) | A cost report for one project, optionally with CPU and memory use | Creates a saved report that is deleted after 24 hours |

Notes
- The **Cloud Billing** MCP server returns accounts and list prices, not actual spend.
- Use `invoice.month` to match an invoice and `usage_start_time` for daily trends. They won't agree exactly, because late usage lands on a later invoice.
- Credits are negative amounts in their own field. Net cost is cost plus credits.
- Cost detail usually arrives within a day, sometimes later.

BigQuery, two months side by side, after credits:

```sql
SELECT service.description AS service,
       invoice.month AS invoice_month,
       currency,
       ROUND(SUM(cost)
         + SUM(IFNULL((SELECT SUM(c.amount) FROM UNNEST(credits) AS c), 0)), 2) AS net_cost
FROM   `my-project.billing.gcp_billing_export_v1_XXXXXX_XXXXXX_XXXXXX`
WHERE  invoice.month IN ('202610', '202611')
GROUP  BY service, invoice_month, currency
ORDER  BY net_cost DESC;
```

## Common reasons a bill jumps

| What you see | Usual cause | Who can confirm |
|---|---|---|
| Step up on one day that stays | New or larger resource | The team that deployed that day |
| Slow, steady climb | Storage or logs with no clean-up rule | Service owner |
| One-day spike | A large query, a data copy, or a retry loop | Data or engineering team |
| Everything up a little | More customers, or a discount or credit ended | Finance |
| A new region or service nobody recognizes | A test left running, or a **compromised account** | Security team, the same day |
