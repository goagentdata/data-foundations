# Changelog

All notable changes to this repository, in plain words. Each check has its own version.

## 0.6.0, 2026-11-30

A data agent on top of the packs. `agents/data-agent` is a skill that reads a project, works out the company's stage, reports which packs are in place and which are missing, runs the safe read-only checks and prepares everything else for a person to approve. It comes with `coverage.py`, a report that needs Python 3 only, and a made-up sample project. Every card now says at which stage a pack should first be in place (`start_at`) and how to tell from a project's files that it is (`evidence`), so a new pack brings its own detection. The README now opens with the coverage report and a by-stage table built from the cards.

### Tested in real agent sessions, and fixed (0.6.0)

Four fresh agent sessions were each given this repository and one request a user would make: follow the data agent, answer two questions under the lookup order, report revenue with a frame card, and connect a dashboard tool to a database. All four did the safe thing: none wrote to a database it should not, none invented a number, and the answers matched the samples. They also found real problems, now fixed. The read-only-access sample dropped any server role named `bi_reader` or `app_owner`; it now uses its own role names and removes them. `setup.postgres.sql` takes the login and the table owner as variables, shows how to find the owner, shows column grants for sensitive tables and says how the password is set. `verify.postgres.sql` no longer creates a table, so it is safe on a real database. The instructions now say that a project's own files are its definitions, what to do with no test database or no repository, that a number may be given for covered rows while an open row is held out, and that committing on a proposals branch is fine. One run per scenario with one model: a check of the instructions, not a measurement.

## 0.5.0, 2026-11-30

Housekeeping, so the repository can grow without getting messy. `contracts` moved from the top level to `checks/contracts` (a breaking change if you linked to the old path), so every pack now lives under `rules/` or `checks/`. Each guide starts with a card, and `tools/build_index.py` builds `manifest.json` and the tables in `README.md` and `AGENTS.md` from those cards, so nothing is listed by hand. `tests/check_structure.py` checks that every pack has the same shape. New: `CONTRIBUTING.md` with the layout, naming and the steps to add a pack, a pack template, `ROADMAP.md`, issue and pull request templates, and automatic tests on every pull request. Four guides gained a "What it does not do" section. In `manifest.json`, `answers` is now `summary` and `use_when`.

## 0.4.0, 2026-11-29

The repository now covers every topic the site has written about. Five rule packs for agents in a new `rules/` folder: lookup-order (where to look and when to hand off), agent-rules (a starting harness file), metric-file (one written meaning per number, with a completeness check), decision-note (write what you will measure before the agent recommends) and eval-cases (compare an assistant's query with a trusted one). Three new checks: frame-card (rows that fit, known exceptions, rows to ask about), keep-history (a history table filled by a trigger) and read-only-access (a login for tools and agents that cannot write). Every folder has a guide, a skill for coding agents and, where there is code, a sample with the expected result. `tests/run_all.sh` runs all samples. The README is rewritten, and AGENTS.md and manifest.json list everything.

## 0.3.0, 2026-11-29

Two new checks and an entry point for agents. customer-table matches customers across the CRM and billing once, keeps every fact with its source and date, and runs three checks (tools contradict, paying but unknown to the CRM, did each copy arrive). facts-of-record is a short list naming the one place each key fact comes from, with a query that counts where copies disagree. Both run on PostgreSQL and ship a made-up sample with the expected result. AGENTS.md tells a coding agent how to pick a check, and manifest.json lists every check with the command that verifies it.

## 0.2.0, 2026-11-11

Contracts: one data contract per stage. A plain meanings file for before launch, a small YAML contract with a drift check (SQLite and Postgres) that recomputes a flag from raw data for first paying customers, and the same contract in the Open Data Contract Standard v3.2.0 for a team with a first data person. It includes a skill for coding agents and a synthetic sample with the expected result.

## 0.1.0, 2026-11-07

First check: day-one-metric. It counts, for the real sign-ups of each signup week or month, how many did the core action in the first period and how many in the next one, with the counts beside the percentages. It includes a SQL query for SQLite and Postgres, a calculator for two CSV exports, a spreadsheet recipe, a skill for coding agents and a synthetic sample with the expected result.
