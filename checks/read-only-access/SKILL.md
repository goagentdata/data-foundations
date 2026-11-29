---
name: read-only-access
description: Use when asked to connect a BI tool, dashboard or AI agent to a database, when a tool uses the application's own login, or before running analysis on a production database. Proposes a separate read-only, time-limited login and verifies it cannot write.
---

# Read-only access

Tools and agents that ask questions get their own login: read only, 30 second limit, capped connections. Guide: README.md in this folder.

## Safe defaults
- You do not create roles or change grants on a real database yourself. You prepare the SQL and a person with admin rights runs it.
- Run the sample only in an empty test database.
- Never ask for, print or store a password. The person sets it.

## Steps
1. Find out which login each tool and agent uses today. If it is the app's login, say so first.
2. Run the sample: `sample/load_sample.sql`, `setup.postgres.sql`, `verify.postgres.sql`. Compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. List the tables in the schema and flag any that hold passwords, tokens or personal data. For those, propose table-by-table grants.
4. Adapt `setup.postgres.sql` (schema, the role that runs migrations) and propose it as a pull request or a message for the admin.
5. After a person runs it, ask them to run steps 1 to 3 of `verify.postgres.sql` with a real table name. Both writes must fail with "permission denied".
6. Report: which tools moved to the new login, which still use the app login, and the three settings on the role.

## Never
- Run `create role`, `grant` or `alter role` on production.
- Treat `default_transaction_read_only` as the lock. The grants are the lock.
- Use the app's login for analysis because it is the one you were given. Say what you were given and ask.
