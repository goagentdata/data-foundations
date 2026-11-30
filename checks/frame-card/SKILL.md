---
name: frame-card
description: Use before summing, counting or reporting from a table with test accounts, refunds, several currencies, statuses or other special rows, or when a total looks too high. Reads the table's frame card, counts rows by whether they fit, are a known exception or fit no slot, and stops on rows the card does not cover.
---

# Frame card

A card per key table: what one row is, the default, the known exceptions, when to stop. Guide: README.md in this folder.

## Safe defaults
- Read-only. Use a replica or an export. Creating the view is a change: propose it as a pull request.
- Never edit a frame card yourself. Propose the change to the table's owner.

## Steps
1. Look for a frame card for the table. If there is none, do not invent the exceptions. List the odd rows you see (negative amounts, internal emails, other currencies, unusual statuses) and ask a person which are exceptions and which need a decision.
2. Run the sample first: `sample/load_sample.sql`, `orders_frame.postgres.sql`. Compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. Classify every row: fits, a named exception, or no slot fits. Use the view if it exists. If it does not, apply the same `case` inside your own read-only query and say you wrote it.
4. Compute the number from rows that fit plus the exceptions the card says to net. Run SQL for every number.
5. If any row fits no slot, do not convert, guess or drop it silently. You may give the number for the rows the card covers, marked as not final, with the open rows listed beside it and the question a person must answer. Do not fold an open row into the number.
6. The view has no date filter. Add the period yourself and state the dates and the date column you used.
7. Report the number, what was excluded and why, and the "no slot fits" count, even when it is zero.

## Never
- Sum a column without checking the card.
- Convert a currency or reinterpret a status the card does not cover.
- Report a total without saying what was left out.
