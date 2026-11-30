# Roadmap

What may come next. Nothing here is promised, and a pack is added only after the idea has been tested and written up on the site.

## Candidates

| Candidate | Kind | What it would cover | Status |
|---|---|---|---|
| flag-test-accounts | check | One flag for team, friends and test accounts, set once and used by every number | Covered in part by frame-card and day-one-metric |
| first-30-days | rule | What a first data person checks in the first month | Idea |
| replica-health | check | Cancelled queries and lag on a read replica | SQL exists in the read-only-access post, not packaged |
| checks for other databases | check | MySQL and BigQuery versions of the PostgreSQL checks | Idea |

## Not planned

- A library or a package to install. These stay files you can read.
- Anything that writes to a production system.
- Vendor-specific integrations.

## Known gaps

- The samples are tested on PostgreSQL 16 and Python 3. Other versions are untested.
- The skills have not been tested end to end in more than one coding agent.
- `eval-cases` automates only the result comparison. The other invariants are described, not run.

Suggestions are welcome as issues.
