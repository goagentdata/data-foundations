# metric-file

```
name: metric-file
kind: rule
summary: Three tools give three values for the same metric.
ask: Defining or changing a metric, or two tools showing different values
runs_on: text file, Python
stage: Before launch, First paying customers, Growing with a first data person
start_at: First paying customers
evidence: file:metrics/*.yaml | file:metrics/*.yml | file:metrics/*.md
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/one-definition-per-metric
check: python3 check_metric_files.py active_customers.yaml sample/incomplete.yaml
       one complete, one incomplete with the missing fields listed, exit code 1
```

## What is it, in plain words?

Ask three tools for "active customers" and you can get three numbers, because each one carries its own definition. A metric file is one small text file per number that says what it means, who is counted and who is left out, the period, the decision it serves, who owns it and where the data comes from. Every dashboard, query and agent reads the same file, and a change to it is reviewed by a person.

`active_customers.yaml` is a filled-in example. `check_metric_files.py` checks that a file names everything a number needs before anyone trusts it.

## What the sample shows

The example file is complete. `sample/incomplete.yaml` says only "Money we made" for a month, and the check lists what is missing: a version, who is counted, the decision, an owner, the source and a time zone.

## How to use it

1. Copy `active_customers.yaml` into a `metrics/` folder in your repository and rewrite it for one number you report. Before launch, a one page glossary with the same headings is enough.
2. Run `python3 check_metric_files.py metrics/`. It needs Python 3 and nothing else, and it only reads.
3. Tell your agent to compute only from these files and to cite the file name and version (see `rules/agent-rules`).
4. A change in a definition is a pull request with a reason, a named reviewer and a before and after number for the last few periods.

## What it does not do

The check confirms that the fields are present. It cannot tell whether the definition is the right one. That stays with the owner.

Background: https://goagentdata.com/posts/one-definition-per-metric and https://goagentdata.com/posts/ai-needs-data-and-context
