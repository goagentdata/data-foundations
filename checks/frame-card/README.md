# frame-card

```
name: frame-card
kind: check
summary: Does the total include test accounts, refunds or rows nobody decided about?
ask: A total that includes test accounts, refunds or other special rows
runs_on: PostgreSQL
stage: Before launch, First paying customers, Growing with a first data person
start_at: First paying customers
evidence: text:frame card | text:frame_match
business_model: all
version: 0.1.0
last_reviewed: 2026-11-29
license: MIT
post: https://goagentdata.com/posts/minsky-frames-for-data-agents
check: load sample/load_sample.sql, run orders_frame.postgres.sql
       naive sum 1579, 400 that fit, a refund of -80, revenue 320, and one EUR row to ask about
```

## What is it, in plain words?

A person who knows your orders table expects certain things without thinking: one row is one order, test accounts do not count, a refund is negative, amounts are in dollars. An agent sees only rows and adds them up. A frame card is ten lines that write those expectations down: what one row is, the default, the known exceptions, and when to stop and ask. The same card as a database view counts each kind of row, so nothing depends on the agent remembering.

## What the sample shows

Eight made-up orders. Adding the amount column gives 1,579 dollars. The card sets aside two internal test orders and one unpaid order, nets one refund, and sends one euro order to a person. Revenue is 320 dollars.

In our small test, one open model answered 1,369 or 1,449 dollars from the table alone, counting the test accounts. With the card, two of its three answers came to 320 dollars and the third stopped to ask about the euro order. A smaller model left the test accounts out but got the sums wrong, which is why the card says to run SQL for every number. Three runs per case: a direction, not a measurement.

## How to use it

1. Run on the sample first: `psql -f sample/load_sample.sql -f orders_frame.postgres.sql`, and compare with `sample/expected-output.txt`.
2. Copy `frame-card.md` next to your agent's instructions file and rewrite it for one table that feeds a number you report. Keep it to about ten lines.
3. Change the `case` in `orders_frame.postgres.sql` to match your card. Keep the stop rule before the exceptions: the first match wins.
4. Point the agent at the view, not the raw table, and have it report the "no slot fits" count with every answer.

## What it does not do

- It does not find your exceptions. A person who knows the table writes them down.
- It does not convert currencies or decide what to do with a row that fits no slot. It counts those rows and sends them to a person.
- One card covers one table. Start with the table behind a number you report.

Background: https://goagentdata.com/posts/minsky-frames-for-data-agents
