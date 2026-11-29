---
name: lookup-order
description: Use for any question about company data that asks for a number, such as counts, revenue, churn, active customers or conversion. Makes the agent look in a fixed order (definitions, approved queries, certified tables, raw tables), name the rung it used, and hand the question to the owner when no written definition covers it.
---

# Lookup order

Definitions first, approved queries second, certified tables third, raw tables last. Name the rung. Hand off when nothing fits. The full rule is `lookup-order.md` in this folder: follow it exactly.

## Safe defaults
- Read-only access only. Never write to the database or to any file under the data folder.
- Never edit `definitions.md` yourself. Propose additions for the owner to approve.

## Steps
1. Find the team's definitions file. If there is none, say so, and offer `definitions.md` here as the starting shape. Do not answer number questions from raw tables until the terms are defined.
2. For each question, check every term against the glossary. A term with no written definition is a handoff, whichever rung you are on.
3. If an approved query fits, run it exactly as written. Fill in the parameters only.
4. End every answer with: `Source: rung <1 to 4>, <name>, owner <name>.` Say on that line if you wrote any query yourself.
5. For a handoff, write a message for the owner with the question word for word, the search trail on each rung, and what is missing. A person sends it.

## Never
- Produce a tentative number or a rough estimate in a handoff.
- Improve or rewrite an approved query.
- Answer from raw tables without telling the reader it is the weakest rung.
