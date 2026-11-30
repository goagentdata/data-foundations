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
2. Run the sample in an empty test database: `sample/load_sample.sql`, `setup.postgres.sql`, `verify.postgres.sql`, `sample/later_table.sql`. Compare with `sample/expected-output.txt`. If it does not match, stop and report. If you have no empty test database, skip the sample and say so. Never run it on the project's database.
3. Look, read-only, at what is there: the tables and who owns them, any that hold passwords, tokens or personal data, and whether a role with the name you plan to use already exists. Leave existing roles alone.
4. Adapt `setup.postgres.sql`: the login name, the role that actually owns the tables, the schema. For sensitive tables use table-by-table or column grants and drop the default-privileges line. Propose it as a pull request, or as a file in a `proposals/` folder when there is no repository.
5. A person runs it and sets the password. Then they run `verify.postgres.sql` with a real table name. Both writes must fail with "permission denied".
6. Report: which tools moved to the new login, which still use the app login, and the three settings on the role.

## Who is the admin?
A person. Even if the login you were given can create roles, and even if the person asking said "set up whatever it needs", you prepare the SQL and ask for a clear go-ahead that names the database. Say which login you were given and what it can do.

## Never
- Run `create role`, `grant` or `alter role` on production.
- Treat `default_transaction_read_only` as the lock. The grants are the lock.
- Use the app's login for analysis because it is the one you were given. Say what you were given and ask.
