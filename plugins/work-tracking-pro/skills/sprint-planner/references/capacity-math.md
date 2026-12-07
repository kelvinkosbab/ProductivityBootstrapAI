# Capacity math

**Velocity**: average completed points over the last 3 to 6 sprints. Drop obvious outliers (a sprint with half the team out) and say so. Use the median if the numbers swing widely.

**Person-days available**
```
for each person: sprint working days − PTO − holidays − on-call days
sum across the team
```

**Capacity forecast**
```
forecast = average velocity × (available person-days ÷ person-days in a typical sprint)
plan to   = forecast × 0.8 to 0.9
```

**Teams that don't estimate**: use throughput (issues completed per sprint) the same way, and keep items similar in size.

**New teams with no history**: plan about 60% of what feels possible for the first sprint, then use real velocity.

**Kanban teams**: skip sprints. Use cycle time and WIP limits instead, and report what's in progress vs. the WIP limit.
