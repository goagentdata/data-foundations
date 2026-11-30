# data-foundations

**Data rules your coding agent follows, until you hire a data person.**

An AI agent connected to your database will answer any question you ask. It will join two tables, pick its own meaning of "active customer" and hand you a confident number. A wrong number looks exactly like a right one.

This repository is a set of small files that close that gap: rules that tell the agent where to look and when to stop, and checks that prove a number on your own data. Each one comes with made-up sample data and the exact output you should get, so you can see it work before you trust it.

Free, vendor-neutral, MIT licensed. Nothing to install.

## Start here

**You have a coding agent** (Claude Code, Cursor or similar). Clone this repository next to your project and tell the agent:

> Read AGENTS.md in data-foundations. Before answering questions about our data, follow rules/lookup-order. Run the sample for any check before using it on our data.

**You have no coding agent and no repository.** Open the guide in any folder below. Each one has a plain-words explanation and a path that needs only a document or a spreadsheet.

**You want to see it work first.** Three commands, Python 3 only:

```
python3 rules/lookup-order/sample/check.py
cd rules/eval-cases && python3 compare_queries.py sample/shop.sql sample/trusted.sql sample/candidate_wrong.sql
```

```
approved query: active customers: 2
naive: customers with any order in the window: 5
DIFFERENT
  only in trusted:   (2,)
  only in candidate: (5,)
```

Same shop, same nine orders. The query a person approved says 2 active customers. The query an agent tends to write without a rule says 5, because it counts a refund, a pending order, a failed order and a test account.

## What is in it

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

## Where to start, by stage

| Stage | Do these first | Why |
|---|---|---|
| Before launch | lookup-order, read-only-access, day-one-metric | One or two numbers matter. Define them, protect the database, and count real users only. |
| First paying customers | metric-file, facts-of-record, customer-table, keep-history, frame-card | Billing and a CRM arrive. Copies drift, values get overwritten, and wrong numbers now cost money. |
| Growing, with a first data person | contracts, eval-cases, agent-rules, decision-note | More people and agents ask more questions than one person can review. |

If you only do one thing: `rules/lookup-order`. It is two text files.

## What every folder contains

- `README.md`: the guide. What it is in plain words, what the sample shows, how to use it, and what it does not do.
- `SKILL.md`: instructions for a coding agent, with safe defaults and a "never" list.
- The files themselves: SQL, a small Python tool or a template.
- `sample/`: made-up data and `expected-output.txt`.

## How it is organised

```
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

The Python and SQLite samples need Python 3 only. The PostgreSQL samples need `psql` pointed at an **empty test database** (PostgreSQL 14 or later). They create and drop tables and two roles, so never point them at real data. The same tests run automatically on every pull request. Last full run by hand: 30 November 2026, PostgreSQL 16, all passed.

What "tested" means here: the code produces the stated output on the sample. The small model tests mentioned in the guides are a few runs on made-up data. They show a mechanism, not a measured effect.

## Safe by default

- Every check reads data and prints a result. None writes to a production system.
- SQL that creates a role, a table, a view or a trigger is for a person with admin rights to run, after reading it.
- Any change a check suggests goes through a pull request that a person approves.
- The rules guide the agent. Your database grants are what enforce them, so give the agent read-only access.

## What this is not

- Not a data warehouse, a BI tool or a library. These are files.
- Not a substitute for a data person. It covers the mistakes that cost the most before you have one.
- Not finished. See the [changelog](CHANGELOG.md) and the [roadmap](ROADMAP.md). Issues are open, and pull requests are reviewed before they are merged.

## Licenses

Code and rules are MIT, see [LICENSE](LICENSE). Written content is CC BY 4.0, see [LICENSE-CONTENT.md](LICENSE-CONTENT.md).

## More

Each guide links to the post that explains the idea behind it. All posts are at https://goagentdata.com.
