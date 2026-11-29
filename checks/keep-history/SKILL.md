---
name: keep-history
description: Use when asked for a number as of a past date, when a table overwrites values such as plan, status or owner, or when last month's count cannot be reproduced. Checks whether history is kept and proposes a history table filled by a database trigger.
---

# Keep history

A past date is answerable only if the old values were kept. Guide: README.md in this folder.

## Safe defaults
- You do not create tables, functions or triggers on a real database yourself. You prepare the SQL as a pull request and a person with admin rights runs it.
- Run the sample only in an empty test database.
- Never edit or delete rows in a history table.

## Steps
1. Before answering a question about a past date, check how the table stores change. If it overwrites and no history table exists, say plainly that the past value is not recoverable. Do not rebuild it from today's values.
2. If a history table exists, answer from it with `as_of.postgres.sql` and state the date history began.
3. To add history: run the sample (`sample/load_sample.sql`, `keep_history.postgres.sql`, `sample/run_sample.sql`) and compare with `sample/expected-output.txt`. If it does not match, stop and report.
4. Adapt `keep_history.postgres.sql` to the real table and columns, and propose it as a pull request. Say how often the table changes, so a person can judge the cost.
5. Report: which tables keep history, since when, and which key tables still overwrite.

## Never
- Present today's value as the value on a past date.
- Put the trigger on a high-volume events table.
- Give the app login rights to change the history table.
