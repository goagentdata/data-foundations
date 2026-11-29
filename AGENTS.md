# For coding agents

This repository holds small, tested data checks for companies with no data person. Read this file first.

## How to pick a check

Read `manifest.json`. Each entry has a name, a path, what it answers, the stages it fits and the command that proves it works. Then open that folder's `SKILL.md` and follow it.

| The person asks about | Use |
|---|---|
| Activation, retention, "how many came back" | `checks/day-one-metric` |
| What a field means, or a field whose meaning changed | `contracts` |
| Combining customers across the CRM, billing and the product | `checks/customer-table` |
| The same fact stored in several places with different values | `checks/facts-of-record` |

## Rules that hold for every check

- Read-only on anything a person depends on. Work on a replica or an export. Never write to production.
- Run the check on its sample first and compare with `sample/expected-output.txt`. If it does not match, stop and report.
- Any change goes through a pull request a person approves.
- Ask a person to confirm definitions and owners. Do not guess them.
- Report counts beside percentages, and say what was left out.

Nothing here needs installing. SQL runs on PostgreSQL 14 or later (some checks also ship SQLite); the calculator needs Python 3.
