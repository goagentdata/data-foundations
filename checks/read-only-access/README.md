# read-only-access

```
name: read-only-access
kind: check
summary: Can your dashboard tool or agent change data, or slow the app?
ask: Connecting a dashboard tool or an agent to a database
runs_on: PostgreSQL
stage: Before launch, First paying customers, Growing with a first data person
start_at: Before launch
evidence: text:default_transaction_read_only | text:statement_timeout | text:read_only
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/no-analytics-on-primary
check: load sample/load_sample.sql, run setup.postgres.sql, verify.postgres.sql, then sample/later_table.sql
       the read works, both writes fail with "permission denied", the later table is readable
```

## What is it, in plain words?

A dashboard tool or an AI agent that logs in with your app's own login can change or delete data, and one heavy report can slow the app. This check gives them their own login that can only read, stops any query after 30 seconds, and caps how many connections it can hold. Then it proves the login cannot write.

## What the sample shows

The new login reads the customers table. An update fails with "permission denied". The session then switches the read-only setting off and tries again, and it still fails, because the grants are the lock and the setting is only a seat belt. A table the app creates afterwards is readable without anyone touching the grants.

## How to use it

1. Run on the sample first, in an empty test database: `psql -f sample/load_sample.sql -f setup.postgres.sql -f verify.postgres.sql -f sample/later_table.sql`, and compare with `sample/expected-output.txt`. The sample uses its own role names (`df_sample_reader`, `df_sample_owner`) and removes them at the end, because roles are shared by the whole server.
2. Check three things at the top of `setup.postgres.sql`: the name of the new login, the role that owns your tables (the file shows the query that finds it) and the schema. If a table holds passwords, tokens or personal data, use the table-by-table grants shown in the file.
3. A person with admin rights runs it on your database, for example `psql -v reader=metabase_reader -v owner=<table owner> -f setup.postgres.sql`, then sets a password with `\password metabase_reader`. Give the new login to the dashboard tool and the agent.
4. Run `verify.postgres.sql` with a real table name. It is safe on a real database: it reads, and its two writes must fail.
5. Run `who_reads.postgres.sql` now and then to see which tools are connected and for how long.

## What it does not do

- A session can raise its own time limit. The connection cap and, later, a read replica are what hold the load.
- It does not move reports off the main database. When dashboards refresh on a schedule, add a replica.

Background: https://goagentdata.com/posts/no-analytics-on-primary
