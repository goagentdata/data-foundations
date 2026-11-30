# For coding agents

This repository holds a data agent and the small, tested rules and checks it uses, for companies with no data person. Read this file first.

## Start with the data agent

If the person asked you to set up, review or look after their data, or this is your first visit to their project, open `agents/data-agent/SKILL.md` and follow it. It works out the company's stage, reports what is covered, and sends you to the right packs in order.

## How to pick a single pack

For one specific question, read `manifest.json`. Each entry has a name, a path, when to use it, the stage it starts at and the command that proves it works. Then open that folder's `SKILL.md` and follow it.

<!-- BEGIN:ask -->
| The person asks about | Use |
|---|---|
| "Set up our data", "are we covered", "what should we do about data", or a first visit to a project | `agents/data-agent` |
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
- Run the sample first and compare with `sample/expected-output.txt` (ignore psql NOTICE lines). If it does not match, stop and report. If you have no empty test database for a PostgreSQL sample, skip it and say so.
- The project's own written files are its definitions: its frame card, metric files, definitions file, contracts and facts-of-record list. The files inside this repository are made-up examples, never the project's definitions or owners.
- SQL that creates roles, tables, views or triggers is for a person with admin rights to run. You prepare it as a pull request.
- Any change goes through a pull request a person approves. With no repository, leave drafts in a `proposals/` folder.
- Ask a person to confirm definitions and owners. Do not guess them.
- Report counts beside percentages, say what was left out, and name the source of every number.
- When no written definition covers the question, hand it to the owner. Do not produce a tentative number.

## Running the samples

`bash tests/run_all.sh` runs every sample. The Python ones need Python 3 only. The PostgreSQL ones need `psql` pointed at an empty test database (PostgreSQL 14 or later); they create and drop tables, and one of them (read-only-access) creates and removes two roles named `df_sample_reader` and `df_sample_owner`, so never point them at real data. Nothing here needs installing.
