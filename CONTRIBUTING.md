# How this repository is organised, and how to add to it

The aim is that the twentieth pack looks like the first, and that nothing is listed by hand in two places.

## Layout

```
README.md          what this is, for people
AGENTS.md          what this is, for coding agents
manifest.json      every pack, for tools (generated, do not edit)
VERSION            the repository version
CHANGELOG.md       what changed, in plain words
ROADMAP.md         what may come next
agents/<name>/     an agent skill that puts packs to work for a stage
rules/<name>/      files an agent reads and follows
checks/<name>/     things you run on your data
templates/         the skeleton for a new pack
tools/             build_index.py, which writes the index
tests/             run_all.sh and check_structure.py
```

An **agent** is a skill that works across packs: it decides which ones a company needs and in what order. A **rule** is text an agent follows: an instruction file, a template, a definition format. A **check** runs on data and prints a result. If it does both, it is a check.

## Every pack has the same shape

```
<name>/
  README.md        the guide, with the card at the top
  SKILL.md         instructions for a coding agent
  <files>          SQL, a small Python tool or a template
  sample/          made-up data and expected-output.txt (required when the pack has code)
```

Names:
- Folder: lower case, words joined by hyphens, the same name in the card and in `SKILL.md`.
- SQL: `<what>.<database>.sql`, for example `drift_check.postgres.sql` and `drift_check.sqlite.sql`.
- Sample loader: `sample/load_sample.sql` or CSV files. Expected result: `sample/expected-output.txt`.
- Python: standard library only. No packages to install.

## The card

The first fenced block in a pack's `README.md` is its card. It is the single source for `manifest.json` and for the tables in `README.md` and `AGENTS.md`.

| Field | Meaning |
|---|---|
| `name` | The folder name |
| `summary` | One sentence. A rule: the mistake it prevents. A check: the question it answers. |
| `ask` | What a person would be asking about when an agent should pick this pack |
| `runs_on` | For example `PostgreSQL`, `Python, SQLite`, `text files` |
| `stage` | Every stage it is useful at: Before launch, First paying customers, Growing with a first data person |
| `start_at` | The one stage at which a company should first have it in place. The data agent and the by-stage table use this. |
| `evidence` | How to tell from a project's files that it is in place. Items separated by ` | `, each `file:<pattern>` or `text:<phrase>`. The coverage report uses this, so a new pack brings its own detection. |
| `business_model` | `all`, or the models it fits |
| `version` | The pack's own version, `0.1.0` form |
| `last_reviewed` | Date a person last read it end to end |
| `license` | `MIT` |
| `post` | The goagentdata.com post that explains the idea |
| `check` | The command that runs the sample, then a line saying what it prints. `none: ...` for a pack with no code. |

## Adding a pack

1. Copy `templates/new-pack/` to `rules/<name>/` or `checks/<name>/`.
2. Write the files. Run them on made-up data until the output is what you expect, and save that output as `sample/expected-output.txt`.
3. Fill in the card and the guide. Write `SKILL.md`.
4. Add the sample to `tests/run_all.sh`.
5. Run:
   ```
   python3 tools/build_index.py
   python3 tests/check_structure.py
   bash tests/run_all.sh
   ```
6. Add a line to `CHANGELOG.md` and open a pull request.

## What "done" means for a pack

- It starts from a mistake a real team makes, and a post on the site explains it.
- The code runs on the sample and the output matches, on a clean machine.
- The guide says what it does not do.
- The skill has safe defaults and a "never" list. Nothing in it writes to production.
- Made-up data only. No real names, companies or customer data.
- Plain words. A founder with no data background can read the first section.
- Numbers from small tests are described as small tests.

## Safety rules for everything here

- Checks read. SQL that creates a role, a table, a view or a trigger is for a person with admin rights to run.
- Samples that create or drop anything run only in an empty test database.
- No secrets, tokens or connection strings in any file.

## Versions

- A pack has its own version in its card. Raise it when the pack's behaviour or output changes.
- The repository version is in `VERSION`. Raise the middle number when a pack is added, the last number for fixes.
- Moving or renaming a pack is a breaking change. Say so in the changelog.

## Review

Pull requests are read by a person before they are merged. The automatic checks run the samples and the structure check on every pull request.

## Licenses

Code and rules are MIT. Written content is CC BY 4.0. By contributing you agree to both.
