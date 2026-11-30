# keep-history

```
name: keep-history
kind: check
summary: Can you answer a question about last month, or was it overwritten?
ask: A number as of a past date, or a table that overwrites values
runs_on: PostgreSQL
stage: First paying customers, Growing with a first data person
start_at: First paying customers
evidence: text:_history | text:valid_from
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/skip-the-layer-cake
check: load sample/load_sample.sql, run keep_history.postgres.sql, then sample/run_sample.sql
       paying today 1, paying before the changes 3, six history rows
```

## What is it, in plain words?

Most apps overwrite. When a customer changes plan or cancels, the old value is gone, and "how many paying customers did we have on 1 October?" has no answer. This check makes the database keep every past value of a row in a history table, so any past date stays answerable. The app code does not change.

## What the sample shows

Three customers. One upgrades, one cancels, one is deleted. A count on the app table now says 1 paying customer and cannot say anything else. The history table says 3 before the changes and 1 now, and keeps a row for the deleted customer so last month's count stays right.

## How to use it

1. Run on the sample first, in an empty test database: `psql -f sample/load_sample.sql -f keep_history.postgres.sql -f sample/run_sample.sql`, and compare with `sample/expected-output.txt`.
2. Change `customers` and its columns in `keep_history.postgres.sql` to the table whose past you need: customers, subscriptions, plans.
3. A person with admin rights runs it, not the app login. The last statement copies today's values as the starting point.
4. Ask about any date with `as_of.postgres.sql`: `psql -v as_of='2026-10-01' -f as_of.postgres.sql`.

## What it does not do

- History starts the day you turn it on. It cannot bring back what was already overwritten.
- It adds one insert per change. Do not put it on a table that changes thousands of times a second.

Background: https://goagentdata.com/posts/skip-the-layer-cake
