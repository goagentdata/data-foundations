# customer-table

```
name: customer-table
kind: check
summary: Are customers matched across the CRM and billing once, and do the tools agree?
ask: Combining customers across the CRM, billing and the product
runs_on: PostgreSQL
stage: First paying customers, Growing with a first data person
start_at: First paying customers
evidence: text:customer_facts | text:customer_ids | text:customer_map
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/do-you-need-a-warehouse
check: load sample/load_sample.sql, run customer_table.postgres.sql, then checks.postgres.sql
       prints 4 for the exact-email join and 5 for the matched table, then 3 rows, 1 row and 2 sources
```

## What is it, in plain words?

Your customers live in several tools: the CRM, billing, the product. An AI agent connected to those tools can join them, but it redoes the join for every question, so one mistake in the join comes back in every answer. This check matches customers once into one small table, keeps every fact with its source and the date it was seen, and runs three checks each time the data is copied.

It is not a warehouse. It is the smallest piece of one, and a warehouse can load it later.

## What the sample shows

The sample has 12 CRM customers and 10 billing customers. Two billing emails are capitalised differently from the CRM. A join on the exact email finds 4 customers who are won and active. The matched table finds 5. The three checks then list the customers the CRM calls won but billing does not call active, the paying customer missing from the CRM, and when each copy last arrived.

One run on made-up data, to show the mechanism. It is not a measurement.

## How to use it

1. Use a database separate from the app's. PostgreSQL 14 or later.
2. Load each tool's export into its own table (`crm_export`, `billing_export`) with an `exported_at` column. Run on the sample first: `psql -f sample/load_sample.sql -f customer_table.postgres.sql -f checks.postgres.sql` and compare with `sample/expected-output.txt`.
3. Run `customer_table.postgres.sql` after every copy. It only adds rows.
4. Run `checks.postgres.sql` after it. A person looks at any rows the three checks return.
5. Point your agent at the matched table, not at the raw exports.

## What it does not do

- Email is a weak key. When one person uses two emails, add a mapping row by hand. Do not guess.
- `valid_from` is when the copy saw a value, not when it changed in the tool. A weekly copy dates a change to within a week.
- It does not say which tool is right when two disagree. Use `checks/facts-of-record` for that.

Background: https://goagentdata.com/posts/do-you-need-a-warehouse
