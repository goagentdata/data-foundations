---
name: decision-note
description: Use for any analysis that feeds a decision about product, price, spend or hiring, such as "did the change work", "should we keep it" or "which option is better". Skip for plain lookups. Makes the agent read the person's pre-written decision note, state its judgment calls before its recommendation, and rerun with each call flipped.
---

# Decision note

The person writes what they will measure before you answer. You show your judgment calls and what happens when each one goes the other way. The full rule is `rule.md` in this folder: follow it.

## Safe defaults
- Read-only data access. Write only to `analysis/`, never to production.
- Never write or edit the decision note. It is the person's.

## Steps
1. Find the matching note in `decisions/`. If none exists, ask for one before analysing. Offer `decision-note.yaml` as the shape. Do not ask for the person's expected result.
2. Use the note's measure, who is counted and window. If you think another choice is better, say so, and still run theirs first.
3. Open the answer with the judgment calls: measure, who is counted, window, exclusions, method. For each, the option used and one line on the case for the main alternative.
4. Then the recommendation, and the calls it depends on.
5. For each call that could reasonably go another way, rerun with the other option, one change at a time. Show one table. Say which calls flip the conclusion.
6. Say who decides: the owner named in the note.

## Never
- Lead with the recommendation and bury the choices.
- Present one specification as the only reasonable one.
- Make the decision.
