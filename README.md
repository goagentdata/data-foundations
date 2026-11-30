# data-foundations

**Be covered on data from day one, without a data person.**

You are starting a company. You will ask questions about your customers and your money long before you can hire someone who knows data, and an AI agent will answer every one of them. It will join two tables, pick its own meaning of "active customer" and hand you a confident number. A wrong number looks exactly like a right one.

This repository is the cover for that gap, in two layers:

1. **A set of skills**: small rules and checks, one per mistake that costs a young company the most. Each comes with made-up sample data and the exact output you should get, so you can see it work before you trust it.
2. **A data agent** that puts them to work: it reads your project, works out your stage, tells you what is covered and what is not, does the safe part itself and prepares the rest for you to approve.

Free, vendor-neutral, MIT licensed. Nothing to install.

## Start here

**You have a coding agent** (Claude Code, Cursor or similar). Clone this repository next to your project and tell the agent:

> Read agents/data-agent/SKILL.md in data-foundations and follow it for this project.

It looks first, asks you one question (is this your stage?) and comes back with a one-page coverage report and the next three things to do.

**You have no coding agent.** Run the coverage report yourself. Python 3 only, and it only reads files:

```
python3 agents/data-agent/coverage.py /path/to/your/project
```

Then open the guide of the first missing pack. Each one has a plain-words explanation, and several need only a document or a spreadsheet.

**You want to see it work first.** Run the report on the made-up project in this repository:

```
python3 agents/data-agent/coverage.py agents/data-agent/sample/startup-repo
```

```
Data coverage report for startup-repo
Stage: First paying customers (found stripe, subscription, billing). A person should confirm this.

Before launch
  lookup-order       in place     definitions.md
  day-one-metric     missing
  read-only-access   no file found, check in the database

First paying customers
  metric-file        in place     metrics/active_customers.yaml
  customer-table     no file found, check in the database
  facts-of-record    missing
  frame-card         missing
  keep-history       no file found, check in the database

Growing with a first data person  (later, not due yet)
  agent-rules        not yet
  decision-note      not yet
  eval-cases         not yet
  contracts          not yet

Covered: 2 of 8 due at this stage.
Next, in this order:
  1. day-one-metric: Of the real people who signed up, how many came back?  (checks/day-one-metric)
  2. read-only-access: Can your dashboard tool or agent change data, or slow the app?  (checks/read-only-access)
  3. customer-table: Are customers matched across the CRM and billing once, and do the tools agree?  (checks/customer-table)
```

## What you need, by stage

You do not need all of it on day one. Before launch, three packs are enough.

<!-- BEGIN:stages -->
| Stage | Have these in place | Count |
|---|---|---|
| Before launch | [lookup-order](rules/lookup-order/README.md), [day-one-metric](checks/day-one-metric/README.md), [read-only-access](checks/read-only-access/README.md) | 3 |
| First paying customers | [metric-file](rules/metric-file/README.md), [customer-table](checks/customer-table/README.md), [facts-of-record](checks/facts-of-record/README.md), [frame-card](checks/frame-card/README.md), [keep-history](checks/keep-history/README.md) | 5 |
| Growing with a first data person | [agent-rules](rules/agent-rules/README.md), [decision-note](rules/decision-note/README.md), [eval-cases](rules/eval-cases/README.md), [contracts](checks/contracts/README.md) | 4 |
<!-- END:stages -->

Stages are cumulative: at first paying customers you want the first two rows.

If you only do one thing: [lookup-order](rules/lookup-order/README.md). It is two text files.

## What is in it

### The agent: start here

<!-- BEGIN:agents -->
| Agent | What it does | Stage |
|---|---|---|
| [data-agent](agents/data-agent/README.md) | Works out your stage, shows which packs you have and which you lack, runs the safe checks, and prepares the rest for a person to approve. | All |
<!-- END:agents -->

### Rules: files your agent reads

<!-- BEGIN:rules -->
| Rule | The mistake it prevents | Stage |
|---|---|---|
| [agent-rules](rules/agent-rules/README.md) | The agent reads anything, checks nothing and never says "I don't know". | From first paying customers |
| [decision-note](rules/decision-note/README.md) | You adopt the agent's recommendation without noticing the choices behind it. | All |
| [eval-cases](rules/eval-cases/README.md) | A model or instruction change quietly breaks answers that used to be right. | All |
| [lookup-order](rules/lookup-order/README.md) | The agent invents a definition and returns a number nobody can trace. | All |
| [metric-file](rules/metric-file/README.md) | Three tools give three values for the same metric. | All |
<!-- END:rules -->

### Checks: things you run on your data

<!-- BEGIN:checks -->
| Check | The question it answers | Runs on | Stage |
|---|---|---|---|
| [contracts](checks/contracts/README.md) | Did a field keep its name and quietly change its meaning? | SQLite, PostgreSQL | All |
| [customer-table](checks/customer-table/README.md) | Are customers matched across the CRM and billing once, and do the tools agree? | PostgreSQL | From first paying customers |
| [day-one-metric](checks/day-one-metric/README.md) | Of the real people who signed up, how many came back? | Python, SQLite, PostgreSQL | All |
| [facts-of-record](checks/facts-of-record/README.md) | Which one place does each fact come from, and how many copies disagree? | PostgreSQL | All |
| [frame-card](checks/frame-card/README.md) | Does the total include test accounts, refunds or rows nobody decided about? | PostgreSQL | All |
| [keep-history](checks/keep-history/README.md) | Can you answer a question about last month, or was it overwritten? | PostgreSQL | From first paying customers |
| [read-only-access](checks/read-only-access/README.md) | Can your dashboard tool or agent change data, or slow the app? | PostgreSQL | All |
<!-- END:checks -->

Stages: before launch, first paying customers, growing with a first data person.

## What every folder contains

- `README.md`: the guide. What it is in plain words, what the sample shows, how to use it, and what it does not do.
- `SKILL.md`: instructions for a coding agent, with safe defaults and a "never" list.
- The files themselves: SQL, a small Python tool or a template.
- `sample/`: made-up data and `expected-output.txt`.

## How it is organised

```
agents/<name>/     an agent that puts the rest to work
rules/<name>/      files your agent reads and follows
checks/<name>/     things you run on your data
templates/         the skeleton for a new pack
tools/ and tests/  the index builder and the sample tests
```

Every pack has the same four parts, listed above. The tables on this page, `AGENTS.md` and `manifest.json` are generated from each pack's own guide, so there is one place to edit. To add a pack or to see the conventions, read [CONTRIBUTING.md](CONTRIBUTING.md). What may come next is in [ROADMAP.md](ROADMAP.md).

## Tested

Every sample is run and compared with its expected output:

```
bash tests/run_all.sh
```

The Python and SQLite samples need Python 3 only. The PostgreSQL samples need `psql` pointed at an **empty test database** (PostgreSQL 14 or later). They create and drop tables, and one creates and removes two sample roles, so never point them at real data. The same tests run automatically on every pull request. Last full run by hand: 30 November 2026, PostgreSQL 16, all passed.

What "tested" means here: the code produces the stated output on the sample. The small model tests mentioned in the guides are a few runs on made-up data. They show a mechanism, not a measured effect.

## Safe by default

- Every check reads data and prints a result. None writes to a production system.
- SQL that creates a role, a table, a view or a trigger is for a person with admin rights to run, after reading it.
- Any change a check suggests goes through a pull request that a person approves.
- The rules guide the agent. Your database grants are what enforce them, so give the agent read-only access.

## What this is not

- Not a data warehouse, a BI tool or a library. These are files.
- Not a substitute for a data person. It covers the mistakes that cost the most before you have one.
- Not an agent that runs by itself. It is a set of instructions your own coding agent follows, with a person approving every change.
- Not finished. See the [changelog](CHANGELOG.md) and the [roadmap](ROADMAP.md). Issues are open, and pull requests are reviewed before they are merged.

## Licenses

Code and rules are MIT, see [LICENSE](LICENSE). Written content is CC BY 4.0, see [LICENSE-CONTENT.md](LICENSE-CONTENT.md).

## More

Each guide links to the post that explains the idea behind it. All posts are at https://goagentdata.com.
