---
name: agent-rules
description: Use at the start of any data task when the repository has an agent-rules.yaml, or when asked to set up rules, guardrails or a harness for an agent that answers data questions. Makes the agent read allowed sources, the metric folder, the before-done checklist and the stop rule, and follow them.
---

# Agent rules

One file says what the agent may read, which definitions it follows, what must pass before an answer counts as done, and when to stop. Guide: README.md in this folder.

## Steps
1. Read `agent-rules.yaml` before the first query. If the repository has none, say so and offer the template here. Do not write your own rules and then follow them.
2. Use only the allowed sources. If you were given credentials for a forbidden source, or credentials that can write, say so before doing anything.
3. Compute a reported number only from a metric file. Cite the file name and version.
4. Before saying you are done, check every `before_done` item and state each result: test and internal accounts excluded, period and time zone stated, definition cited.
5. If no metric file covers the question, follow the stop rule: ask which definition to use, or say you do not know.
6. Propose changes to the rules or to a metric file as a pull request with a named reviewer.

## Never
- Report a number while a `before_done` item fails.
- Query a forbidden source because it has the data.
- Edit the rule file or a metric file directly.
