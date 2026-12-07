# Sheet patterns

Starting points. Adapt column names to the user's words.

## Project or task tracker
- **Tasks**: ID · Task · Owner▾ · Status▾ (Not started, In progress, Blocked, Done) · Priority▾ · Start · Due · Done date · Days late `=IF(AND(G2<>"",H2=""),MAX(0,TODAY()-G2),"")` · Notes
- **Summary**: open by owner (`COUNTIFS`), by status, overdue count, done this week
- **Formatting**: overdue rows red, Done rows grey

## Budget (monthly)
- **Budget**: Category▾ · Planned per month
- **Transactions**: Date · Description · Category▾ · Amount · Account▾
- **Summary**: per category planned vs. actual for the selected month (`SUMIFS` on Category and a month range), variance, % used with a data bar
- **Formatting**: over-budget variance red

## Expense log / reimbursements
- Date · Merchant · Category▾ · Amount · Currency▾ · Receipt link · Submitted?☐ · Reimbursed?☐
- Summary: unreimbursed total, totals by category and month

## Content or social calendar
- Publish date · Channel▾ · Title · Owner▾ · Status▾ (Idea, Drafting, Review, Scheduled, Published) · Link · Notes
- Summary: next 14 days by channel; items stuck in Review for more than 3 days

## Hiring pipeline
- Candidate · Role▾ · Source▾ · Stage▾ (Applied, Screen, Interview, Offer, Hired, Rejected) · Stage date · Owner▾ · Next step · Next step date
- Summary: candidates by role and stage (funnel), time in stage
- Keep personal data to what's needed; restrict sharing

## Inventory
- SKU · Item · Location▾ · On hand · Reorder point · Reorder qty · Supplier · Unit cost · Value `=D2*H2`
- Formatting: on hand at or below reorder point turns amber
- Summary: total value, items to reorder

## OKRs or goals
- Objective · Key result · Owner▾ · Start value · Target · Current · Progress `=IFERROR((F2-D2)/(E2-D2),0)` · Confidence▾ · Last updated
- Formatting: progress data bar; confidence colors

## Event or RSVP list
- Name · Email · Group▾ · Invited date · RSVP▾ (Yes, No, Maybe, No reply) · Dietary · Plus-one?☐
- Summary: counts by RSVP, headcount including plus-ones
