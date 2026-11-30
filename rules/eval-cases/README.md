# eval-cases

```
name: eval-cases
kind: rule
summary: A model or instruction change quietly breaks answers that used to be right.
ask: Testing an assistant's data answers, or a change of model or instructions
runs_on: text file, Python, SQLite
stage: Before launch, First paying customers, Growing with a first data person
start_at: Growing with a first data person
evidence: file:evals/*.yaml | file:evals/*.yml
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/evals-for-data-answers
check: python3 compare_queries.py sample/shop.sql sample/trusted.sql sample/candidate_right.sql, then the same with sample/candidate_wrong.sql
       MATCH: 1 row(s), then DIFFERENT with 2 against 5, exit code 1
```

## What is it, in plain words?

A wrong data answer looks exactly like a right one. The way to catch it is a short list of questions whose right answer you can compute: for each, a query a person trusts. Whenever the model, the instructions or a definition changes, ask the questions again and compare what the assistant's query returns with what the trusted query returns.

`case.yaml` is one such case, with the extra checks that need no answer key: ask the same thing in other words, check that parts add up to the total, compare with a second source. `compare_queries.py` does the comparison.

## What the sample shows

On the made-up shop, the trusted query counts 2 active customers. A query that matches prints MATCH. A query that forgot to exclude refunds, pending orders and the test account returns 5, and the tool prints both sides and exits with an error so a script can stop on it.

## How to use it

1. Before launch: write five questions with their trusted queries. That is enough.
2. Copy `case.yaml` into an `evals/` folder, one file per question, and fill in the question, the trusted query, the definition and the owner.
3. Ask the assistant each question in a fresh session with read-only credentials and your real instructions. Save the query it wrote.
4. Run `python3 compare_queries.py <database or .sql file> trusted.sql candidate.sql`. It needs Python 3 and nothing else, works on SQLite, and opens the data read-only.
5. Each miss goes to the owner, and becomes a new case.

## What it does not do

The comparison runs on SQLite. On another database, run both queries there and compare the result sets the same way. The other checks in `case.yaml` are described, not automated.

Background: https://goagentdata.com/posts/evals-for-data-answers
