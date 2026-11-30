# decision-note

```
name: decision-note
kind: rule
summary: You adopt the agent's recommendation without noticing the choices behind it.
ask: "Did it work", "should we keep it", "which option is better"
runs_on: text files
stage: Before launch, First paying customers, Growing with a first data person
start_at: Growing with a first data person
evidence: file:decisions/*.yaml | file:decisions/*.yml | file:decisions/*.md
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/your-agent-has-an-opinion
check: none: two template files, no code
       read them with a person before use
```

## What is it, in plain words?

When you ask an agent "did the new onboarding work?", it makes several judgment calls on the way: which measure, who is counted, which dates. Then it gives a recommendation, and people tend to move toward it without noticing. Checking the arithmetic does not catch this, because the arithmetic is right.

The guard is to write your own note first, before the agent says anything: the decision, the measure, who is counted, the window, and what result would change your mind. Then ask. Then compare, and have the agent rerun the analysis with each judgment call flipped, one at a time.

`decision-note.yaml` is the note. `rule.md` is the rule for your agent's instructions file.

## How to use it

1. Before the session, fill in `decision-note.yaml` and commit it under `decisions/`. Keep your expected result out of the file, on paper, because the agent reads the file.
2. Add `rule.md` to your agent's instructions file, such as `CLAUDE.md` or `AGENTS.md`.
3. Ask your question. The answer should open with the judgment calls it made, then the recommendation.
4. Compare with your note and your expected result. Where they differ, ask for the rerun table.
5. A named person makes the decision.

No repository? Write the same five lines in a document before you open the chat.

## What it does not do

Whether the rule lowers deference to the agent is untested. The rule guides the agent; read-only credentials enforce only the write limit.

Background: https://goagentdata.com/posts/your-agent-has-an-opinion
