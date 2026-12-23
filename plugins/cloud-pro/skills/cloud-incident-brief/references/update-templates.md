# Incident update templates

Fill in only confirmed facts. Mark gaps as [TBD].

## Customers: first notice

> We're looking into a problem with <feature>. Since about <time and zone>, some people may see <what they see>. <Workaround, if there is one.> We'll update you by <time>.

## Customers: resolved

> The problem with <feature> is fixed as of <time and zone>. Between <start> and <end>, <impact in plain words>. <What to do now, for example "If your order failed, please try again."> We're sorry for the trouble.

## Leadership

> **<Service>: <investigating / fix in progress / resolved>**
> - Impact: <who, how many, since when>
> - Risk: <money, data, deadlines, or "none known">
> - Doing now: <action> (<owner>)
> - Need from you: <decision, or "nothing">
> - Next update: <time>

## Team channel

> **<Service> incident, <status>.** Lead: <name>. Started <time>. Symptoms: <one line>. Evidence: <links>. Trying: <action>. Please don't deploy to <service> until this is cleared.

## Follow-up review outline

1. Summary in three sentences
2. Impact: people, duration, money
3. Timeline with sources
4. What caused it, and what made it worse or harder to spot
5. What went well
6. Actions, each with one owner and a date

Write it without blame: describe what the system allowed, not who made the mistake.

## Common alert words

| Term | In plain words |
|---|---|
| 5xx errors | The service failed to answer |
| 4xx errors | The request was refused or wrong, often a sign-in or bad link |
| p99 latency | How slow the slowest 1 in 100 requests are |
| Throttling, `429`, quota exceeded | A limit was reached and extra requests are turned away |
| `INSUFFICIENT_DATA` (CloudWatch) | Not enough data to judge; not necessarily a fault |
| OOM, out of memory | The program ran out of memory and stopped |
| Unhealthy target or instance | A server stopped passing its check, so traffic avoids it |
| Failover | Switched to the backup |
