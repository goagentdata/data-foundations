---
name: eval-cases
description: Use when asked to test, evaluate or check an AI assistant's data answers, after a change of model, instructions or metric definition, or when setting up trusted queries. Runs each written case, compares the assistant's query result with the trusted query's result, and reports misses to the case owner.
---

# Eval cases

A fixed set of questions, each with a query a person trusts. Compare result sets, not wording. Guide: README.md in this folder.

## Safe defaults
- Read-only credentials. Run on a copy of the data.
- Never edit a trusted query or a case to make a run pass. Propose the change to the case owner.
- Never use a case marked `holdout: true` while tuning instructions.

## Steps
1. Find the cases in `evals/`. If there are none, say so and offer `case.yaml` as the shape. A person writes the trusted queries. You may draft, and a person approves.
2. Run the sample first: the two commands in README.md. Compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. For each case: get the assistant's query from a fresh session with the real instructions, run the trusted query and the assistant's query on the same data, and compare result sets.
4. Run each invariant listed in the case, including every rephrasing. A case that passes only sometimes is a finding.
5. Record the model and the date with every run. Compare with the previous run, so new failures stand out.
6. Report a table: case, pass or fail, and for each failure the two results and a likely cause. Send misses to the case owner.

## Never
- Judge an answer by how confident or well written it is.
- Store a number as the expected answer when the data changes. Run the trusted query on today's data.
- Mark a case as passed after changing what it expects.
