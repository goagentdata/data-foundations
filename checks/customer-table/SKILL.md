---
name: customer-table
description: Use when asked to combine customers across the CRM, billing and the product, when counts differ between tools, or before answering repeated questions that join those tools. Matches customers once into one table with source and date for every fact, and runs three read-only checks.
---

# Customer table

Match customers across tools once, in one table that keeps history, and answer from that table. Guide: README.md in this folder.

## Safe defaults
- Work in a database separate from the app's. Never write to production or to the tools themselves.
- The only writes are inserts into `customer_ids` and `customer_facts`. Never update or delete rows there.
- Any change to the SQL or the schedule goes through a pull request a person approves.
- You guide the work. Database grants are what enforce it. If your login can update or delete history, say so in the report.

## Steps
1. Find the exports. Ask which tools hold customers and how each export arrives. Each export table needs an email and an `exported_at` time.
2. Run the sample first: `sample/load_sample.sql`, `customer_table.postgres.sql`, `checks.postgres.sql`. Compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. Ask a person to confirm the key. The default is the lower-cased email. Do not invent fuzzy matching. Two emails for one person need a mapping row a person adds.
4. Run `customer_table.postgres.sql` on the real exports, then `checks.postgres.sql`.
5. Report: the count from the matched table next to the count from an exact join, the rows from each check, and the last arrival per source.
6. For later questions about customers, read the matched table. Do not join the raw exports again. If the table is older than the question needs, say so before answering.
7. Close with two lines: who owns the table and the checks, and which facts have no place of record yet (see `checks/facts-of-record`). If nobody owns it, write "owner needed".

## Never
- Join raw tool exports for a customer count when the matched table exists.
- Update or delete rows in `customer_facts`.
- Decide which tool is right when two disagree. Report the disagreement and ask the owner.
- Report a count without the date of the newest copy behind it.
