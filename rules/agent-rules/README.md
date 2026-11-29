# agent-rules

```
name: agent-rules
stage: First paying customers, Growing with a first data person
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
check: none: a template file, no code
       read it with a person before use
```

## What is it, in plain words?

An AI model is an engine. The harness is the rest of the car: what it may read, what it must not touch, which definitions it follows, the checks its answer must pass, and when it must stop and ask. `agent-rules.yaml` is one short file that says those five things for a data agent.

It is a starting point, written for a team with first paying customers. Before launch, a rule file and a one page glossary are enough.

## How to use it

1. Copy `agent-rules.yaml` into your repository, next to your agent's instructions file, and point the instructions at it.
2. Replace the source names with your own read-only copies. Give the agent a login with no write grants (see `checks/read-only-access`).
3. Put your metric files in the folder it names (see `rules/metric-file`).
4. At first a person runs the `before_done` list by hand on each answer. Later, each item becomes a small test.
5. Changes to this file and to metric files go through a pull request with a named reviewer.

The rule file guides the agent. Permissions enforce it.

Background: https://goagentdata.com/posts/data-agent-harness
