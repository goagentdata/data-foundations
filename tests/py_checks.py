#!/usr/bin/env python3
"""Sample checks that need more than a diff. Prints 'ok name' or 'FAIL name'. Python 3 only."""
import csv
import os
import sqlite3
import subprocess
import sys

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
failed = 0


def report(name, good, detail=""):
    global failed
    print(("ok    " if good else "FAIL  ") + name + ("" if good else f"  {detail}"))
    failed += 0 if good else 1


# day-one-metric: the first run in expected-output.txt must be reproduced exactly.
d = os.path.join(root, "checks", "day-one-metric")
out = subprocess.run(
    [sys.executable, "day_one_metric.py", "--users", "sample/users.csv", "--events", "sample/events.csv",
     "--event", "recipe_cooked", "--as-of", "2026-11-16"], cwd=d, capture_output=True, text=True).stdout
expected = open(os.path.join(d, "sample", "expected-output.txt"), encoding="utf-8").read()
report("day-one-metric", out.strip() != "" and out.strip() in expected)

# contracts: the drift check finds 0 disagreeing before the change and 15 of 36 after it.
c = os.path.join(root, "checks", "contracts")
sql = open(os.path.join(c, "stage-2-contract", "drift_check.sqlite.sql"), encoding="utf-8").read()
want = {"customers.csv": (36, 0), "customers_after_change.csv": (36, 15)}
for name, (checked, disagreeing) in want.items():
    con = sqlite3.connect(":memory:")
    con.execute("create table customers(customer_id integer, last_order_at text, is_active_customer integer, is_test integer, flag_computed_at text)")
    with open(os.path.join(c, "sample", name), encoding="utf-8") as f:
        rows = list(csv.reader(f))[1:]
    con.executemany("insert into customers values (?,?,?,?,?)", rows)
    got = con.execute(sql).fetchone()
    report(f"contracts ({name})", (got[0], got[1]) == (checked, disagreeing), f"got {got}")

sys.exit(1 if failed else 0)
