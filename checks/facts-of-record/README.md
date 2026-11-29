# facts-of-record

```
name: facts-of-record
stage: Before launch, First paying customers, Growing with a first data person
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
check: load sample/load_sample.sql, run disagreement.postgres.sql
       prints 3 customers whose copies disagree, then pro counts of 2, 1 and 2 by place
```

## What is it, in plain words?

The same fact often sits in several places. A customer's plan is in the app's users table, in billing and in the CRM, and the copies drift. Ask "how many customers are on pro?" and each place gives its own answer.

This check has two parts. `facts-of-record.md` is a short list that names the one place each key fact comes from, for people and agents to read. `disagreement.postgres.sql` counts where the copies disagree with that place.

## What the sample shows

Four made-up customers, with the plan stored in three tables. Three of the four disagree somewhere. The users table says 2 customers are on pro, billing says 1, the CRM says 2. Billing is the record here, so the answer is 1.

In our small test, a smaller open model answered 2 from the tables alone and 1 once it was given the note; a larger model answered 1 both ways. Three runs per case on two models: a direction, not a measurement.

## How to use it

1. Copy `facts-of-record.md` into your repository. Write one line per key fact: plan, status, owner, price. Name an owner for the list.
2. Point your agent's rule file at it.
3. Run on the sample first: `psql -f sample/load_sample.sql -f disagreement.postgres.sql` and compare with `sample/expected-output.txt`.
4. Change the table and column names in `disagreement.postgres.sql` to yours and run it on a replica or an export, on a schedule. A person looks at the rows.

Background: https://goagentdata.com/posts/codd-one-fact-one-place
