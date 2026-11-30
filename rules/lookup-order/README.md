# lookup-order

```
name: lookup-order
kind: rule
summary: The agent invents a definition and returns a number nobody can trace.
ask: Any number about the business: counts, revenue, churn, active customers (use this first)
runs_on: text files
stage: Before launch, First paying customers, Growing with a first data person
start_at: Before launch
evidence: file:*lookup-order*.md | text:## Approved queries
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/agent-lookup-order-and-handoff
check: python3 sample/check.py
       approved query: 2 active customers; the naive count: 5
```

## What is it, in plain words?

Ask an agent "how many active customers?" and it will find two tables, pick its own meaning of "active" and return a confident number. A lookup order tells it where to look, in what order: written definitions first, then queries a person approved, then certified tables, and raw tables last. Every answer ends with a line saying which rung it used. When no rung fits, the agent does not guess. It writes a short handoff for the owner.

Two files: `lookup-order.md` is the rule, `definitions.md` is the example of what it reads.

## What the sample shows

A made-up shop with nine orders. The approved query counts 2 active customers. Counting every customer with any order in the window, which is what an agent tends to write without the rule, gives 5: it includes a refund, a pending order, a failed order and a test account.

In our test, sessions with the rule named their source and owner and wrote a handoff with the search trail; sessions without it did not. One run each on made-up data, not evidence of a general effect.

## How to use it

1. With a repository and a coding agent: copy `lookup-order.md` to where your agent reads its instructions, and `definitions.md` beside your code. `definitions.md` here is a made-up example for a made-up shop: replace all of it with your own, including the owner. Start with the two or three numbers people ask about most.
2. Without a repository: paste the rule into the instructions of the AI tool you use, and keep the definitions in one shared document.
3. Give the agent a read-only login (see `checks/read-only-access`).
4. Try it: ask one question the definitions cover and one they do not. The first should end with a source line. The second should produce a handoff and no number.

## What it does not do

- It does not make a number right. The source line shows the path the agent took, not that the definition is the correct one.
- It does not write your definitions. A person does, and the owner approves each change.
- It does not send the handoff. The agent writes it and a person sends it.

Background: https://goagentdata.com/posts/agent-lookup-order-and-handoff
