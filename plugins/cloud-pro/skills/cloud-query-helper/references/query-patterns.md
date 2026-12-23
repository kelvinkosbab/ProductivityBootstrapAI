# Query patterns

## SQL differences

| Task | BigQuery | Athena (Trino) | Redshift |
|---|---|---|---|
| Table name | `` `project.dataset.table` `` | `"database"."table"` | `schema.table` |
| Last 7 days | `ts >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)` | `ts >= current_timestamp - INTERVAL '7' DAY` | `ts >= DATEADD(day, -7, GETDATE())` |
| Start of month | `DATE_TRUNC(d, MONTH)` | `date_trunc('month', d)` | `DATE_TRUNC('month', d)` |
| Text to number, no error if bad | `SAFE_CAST(x AS INT64)` | `TRY_CAST(x AS bigint)` | `TRY_CAST(x AS bigint)` |
| Safe division | `SAFE_DIVIDE(a, b)` | `a / NULLIF(b, 0)` | `a / NULLIF(b, 0)` |
| Approximate distinct count | `APPROX_COUNT_DISTINCT(x)` | `approx_distinct(x)` | `APPROXIMATE COUNT(DISTINCT x)` |
| Open up a list column | `CROSS JOIN UNNEST(items) AS i` | `CROSS JOIN UNNEST(items) AS t(i)` | `FROM t, t.items AS i` (SUPER type) |
| Newest row per ID | `QUALIFY ROW_NUMBER() OVER (PARTITION BY id ORDER BY ts DESC) = 1` | `ROW_NUMBER()` in a subquery, then `WHERE rn = 1` | same as BigQuery (`QUALIFY`) |

In Athena and Redshift, dividing two whole numbers drops the decimals. Cast one to `double precision` first (`double` in Athena).

## Keep the cost down

- **BigQuery**: dry run with `bq query --use_legacy_sql=false --dry_run '<sql>'`, and cap a run with `--maximum_bytes_billed`. Filter on the partition column. Browse a table with **Preview**, which is free.
- **BigQuery through the MCP server**: use `execute_sql_readonly`. Queries stop after three minutes and return at most 3,000 rows, so summarize in SQL.
- **Athena**: filter on partition columns (often `year`, `month`, `dt`). Parquet or ORC tables scan far less than CSV or JSON. Admins can set a scan limit on the workgroup.
- **Redshift**: provisioned clusters are paid by the hour and serverless by compute used, so a heavy query mainly slows others down. Run big ones off-peak.

## When a query fails

| Message | Usual cause |
|---|---|
| Column "x" cannot be resolved / Unrecognized name | Misspelled column, or an alias used in `WHERE` |
| Access Denied / not authorized | Missing dataset access. Ask the owner for read access to that dataset only |
| Not found: … in location US | The dataset is in another region; set the query location |
| `HIVE_BAD_DATA`, `HIVE_CURSOR_ERROR` | The file's contents don't match the column type |
| Totals too high | A join matched several rows; total each table before joining |
| Zero rows from Athena | New partitions haven't been loaded |

## Log searches

**CloudWatch Logs Insights** (charged by data scanned, so pick the log group and a short time range first)

```
fields @timestamp, @message
| filter @message like /(?i)(error|exception|timeout)/
| sort @timestamp desc
| limit 50
```

Errors over time: replace the last two lines with `| stats count(*) as errors by bin(5m)`.

**Google Cloud Logging** (Logs Explorer)

```
severity>=ERROR
resource.type="cloud_run_revision"
resource.labels.service_name="checkout"
timestamp>="2026-12-22T14:00:00Z"
timestamp<"2026-12-22T15:00:00Z"
```

Lines are joined with AND. Add `-textPayload:"health check"` to leave out noise. Log times are in UTC, so convert them for the user.
