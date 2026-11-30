# agent-rules

```
name: agent-rules
kind: rule
summary: The agent reads anything, checks nothing and never says "I don't know".
ask: Setting up rules or guardrails for an agent that answers data questions
runs_on: text file
stage: First paying customers, Growing with a first data person
start_at: Growing with a first data person
evidence: file:agent-rules.yaml | file:agent-rules.yml
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/data-agent-harness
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

## What it does not do

- It is text. An agent can ignore a line of it, which is why the login must have no write grants.
- It does not write your metric files or decide your definitions.
- The `before_done` list is run by a person until someone turns each item into a test.

The rule file guides the agent. Permissions enforce it.

Background: https://goagentdata.com/posts/data-agent-harness
