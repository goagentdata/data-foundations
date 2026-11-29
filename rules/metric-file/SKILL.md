---
name: metric-file
description: Use when asked to compute, define or change a business metric such as active customers, revenue, churn or conversion, or when two tools show different values for the same number. Makes the agent compute only from a written metric file, cite its name and version, and propose definition changes for the owner to approve.
---

# Metric file

One file per number: meaning, who is counted, period, decision, owner, source. Guide: README.md in this folder.

## Safe defaults
- Read-only data access. Use a copy of the data, never the live database.
- Never create or change a definition yourself. Draft it and ask the named owner.

## Steps
1. Look for the metric file for the number asked about. If none exists, do not pick a definition. Ask which one to use, or offer a draft in the shape of `active_customers.yaml` for the owner to fill in.
2. Run `python3 check_metric_files.py <metrics folder>`. If the file for this number is incomplete, report what is missing before computing anything.
3. Compute exactly what the file says: unit, inclusions, exclusions, window, time zone. Never show a partial period as complete.
4. Count the excluded rows inside your result (`is_test`, `is_internal`). That count must be zero.
5. If the file names a `reconcile_with` source, run the same period through it and report the gap. Investigate any gap the `expected_gap` line does not explain.
6. Cite the file name and version in the answer.
7. For a change: open a pull request with the reason, a named reviewer, and the number before and after for the last few periods.

## Never
- Report a metric without citing its file and version.
- Blend two definitions to make numbers agree.
- Change a metric file without the owner's approval.
