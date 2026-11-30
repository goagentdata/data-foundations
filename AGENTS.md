# For coding agents

This repository holds small, tested data checks and rule files for companies with no data person. Read this file first.

## How to pick

Read `manifest.json`. Each entry has a name, a path, when to use it, the stages it fits and the command that proves it works. Then open that folder's `SKILL.md` and follow it.

<!-- BEGIN:ask -->
| The person asks about | Use |
|---|---|
| Setting up rules or guardrails for an agent that answers data questions | `rules/agent-rules` |
| "Did it work", "should we keep it", "which option is better" | `rules/decision-note` |
| Testing an assistant's data answers, or a change of model or instructions | `rules/eval-cases` |
| Any number about the business: counts, revenue, churn, active customers (use this first) | `rules/lookup-order` |
| Defining or changing a metric, or two tools showing different values | `rules/metric-file` |
| What a field means, or a field whose meaning changed | `checks/contracts` |
| Combining customers across the CRM, billing and the product | `checks/customer-table` |
| Activation, retention, "how many came back" | `checks/day-one-metric` |
| The same fact stored in several places with different values | `checks/facts-of-record` |
| A total that includes test accounts, refunds or other special rows | `checks/frame-card` |
| A number as of a past date, or a table that overwrites values | `checks/keep-history` |
| Connecting a dashboard tool or an agent to a database | `checks/read-only-access` |
<!-- END:ask -->

## Rules that hold everywhere

- Read-only on anything a person depends on. Work on a replica, an export or a test database. Never write to production.
- Run the sample first and compare with `sample/expected-output.txt`. If it does not match, stop and report.
- SQL that creates roles, tables, views or triggers is for a person with admin rights to run. You prepare it as a pull request.
- Any change goes through a pull request a person approves.
- Ask a person to confirm definitions and owners. Do not guess them.
- Report counts beside percentages, say what was left out, and name the source of every number.
- When no written definition covers the question, hand it to the owner. Do not produce a tentative number.

## Running the samples

`bash tests/run_all.sh` runs every sample. The Python ones need Python 3 only. The PostgreSQL ones need `psql` pointed at an empty test database (PostgreSQL 14 or later); they create and drop tables and two roles, so never point them at real data. Nothing here needs installing.
