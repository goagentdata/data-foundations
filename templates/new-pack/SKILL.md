---
name: pack-name
description: Use when <the situations and phrases that should trigger this>. <One sentence on what the agent then does>, read-only.
---

# Pack name

One or two sentences: what this is. Guide: README.md in this folder.

## Safe defaults
- Read-only. Use a replica, an export or a test database. Never write to production.
- Any change goes through a pull request a person approves. Never commit it yourself.
- You guide the work. Database grants are what enforce it.

## Steps
1. Find what you need, and what to ask a person.
2. Run the sample first and compare with `sample/expected-output.txt`. If it does not match, stop and report.
3. Run on the real data, read-only.
4. Report: the result, what was left out, and who owns it. If nobody does, write "owner needed".

## Never
- The things an agent must not do here, one per line.
