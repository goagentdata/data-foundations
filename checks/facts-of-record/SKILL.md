---
name: facts-of-record
description: Use when the same fact (plan, status, owner, price) is stored in more than one table or tool, when two sources give different counts, or before answering a count that depends on such a fact. Reads the list of places of record and reports where copies disagree, read-only.
---

# Facts of record

One named place per key fact. Answer from that place, and say how many copies disagree. Guide: README.md in this folder.

## Safe defaults
- Read-only. Use a replica or an export. Never write to production.
- Never edit `facts-of-record.md` yourself. Propose the change as a pull request for the list's owner.
- You guide the work. Read-only database access is what enforces it.

## Steps
1. Look for `facts-of-record.md` in the repository. If it is missing, do not write one from a guess. List the facts you found in more than one place and ask a person which place is the record for each.
2. Run the sample first: `sample/load_sample.sql`, then `disagreement.postgres.sql`. Compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. Before answering a question that depends on a listed fact, read it from the place of record only.
4. Run the disagreement query with the real table names. Report the answer from the record, then how many rows disagree in each copy.
5. If the question depends on a fact that is not on the list, stop and ask the owner. Do not pick a source.
6. Close with one line naming the place of record used, and the owner of the list. If nobody owns it, write "owner needed".

## Never
- Answer a count from a copy when a place of record is named.
- Fix a disagreeing copy. Report it.
- Add or change a line in the list without the owner's approval.
