#!/usr/bin/env python3
"""Load the made-up shop and run check.sql. Needs Python 3 only. Usage: python3 check.py"""
import os
import sqlite3

here = os.path.dirname(os.path.abspath(__file__))
con = sqlite3.connect(":memory:")
con.executescript(open(os.path.join(here, "shop.sql"), encoding="utf-8").read())
sql = "\n".join(l for l in open(os.path.join(here, "check.sql"), encoding="utf-8") if not l.startswith("--"))
for what, n in con.execute(sql.strip().rstrip(";")):
    print(f"{what}: {n}")
