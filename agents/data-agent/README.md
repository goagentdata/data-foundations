# data-agent

```
name: data-agent
summary: Works out your stage, shows which packs you have and which you lack, runs the safe checks, and prepares the rest for a person to approve.
ask: "Set up our data", "are we covered", "what should we do about data", or a first visit to a project
runs_on: Python, text files
stage: Before launch, First paying customers, Growing with a first data person
start_at: Before launch
evidence: text:Data coverage report
business_model: all
version: 0.1.0
last_reviewed: 2026-11-30
license: MIT
post: https://goagentdata.com/guide
check: python3 coverage.py sample/startup-repo
       stage first paying customers, 2 of 8 covered, next: day-one-metric, read-only-access, customer-table
```

## What is it, in plain words?

You started a company. You do not have a data person, and you do not know which data mistakes you are exposed to. This is the one thing to hand your coding agent: it looks at your project, works out which stage you are at, and tells you what is covered and what is not. Then it does the safe part of the work itself and prepares the rest for you to approve.

The other folders in this repository are the parts. This is what puts them to work for you, in the right order for your stage.

## What it does, in order

1. **Looks.** It reads your project. It does not open with twenty questions. It asks one: is this the right stage?
2. **Reports.** A one-page coverage report: what is due at your stage, what is in place and where, what is missing.
3. **Does the safe things.** It runs read-only checks on a copy of your data and drafts the text files (definitions, a metric file, a frame card) as proposals.
4. **Stops at the line.** Anything that changes a database, a login or a definition goes to a person: as a pull request or as SQL for an admin to run.
5. **Comes back.** Run it again each month, and when you start charging customers or hire a data person.

## What the sample shows

`sample/startup-repo` is a made-up app with Stripe billing, a definitions file and one metric file. The report guesses "first paying customers" from the billing code, finds 2 of the 8 packs due at that stage, and lists the next three in order.

```
python3 coverage.py sample/startup-repo
```

## How to use it

**With a coding agent.** Clone this repository next to your project and tell the agent:

> Read agents/data-agent/SKILL.md in data-foundations and follow it for this project.

**Without one.** Run the report yourself. It needs Python 3 and nothing else, and it only reads files:

```
python3 coverage.py /path/to/your/project
python3 coverage.py /path/to/your/project --stage before-launch
```

Then open the guide of the first missing pack.

## What it does not do

- The report sees files only. A read-only login or a history table lives in the database and may be in place without leaving a file; those lines say "check in the database".
- "In place" means the file exists. It does not mean the definition in it is right. That stays with the owner.
- The stage is a guess from what is in the project. A person confirms it.
- It matches file names and phrases. A project that only writes about these topics can look covered, so folders such as docs, content and blog are skipped, and a person reads the report before acting on it.
- It does not run on a schedule by itself. You, or your agent tool, run it again.

Background: https://goagentdata.com/guide
