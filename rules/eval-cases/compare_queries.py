#!/usr/bin/env python3
"""Compare the result of a trusted query with the result of a query an agent wrote.

Usage: python3 compare_queries.py <sqlite-db-or-.sql-file> <trusted.sql> <candidate.sql>
Needs Python 3 only. Opens the data read-only (a .sql file is loaded into memory).
Prints MATCH or DIFFERENT, and the rows that are only on one side. Exit code 1 when different.
"""
import sqlite3
import sys


def connect(src):
    if src.endswith(".sql"):
        con = sqlite3.connect(":memory:")
        con.executescript(open(src, encoding="utf-8").read())
        return con
    return sqlite3.connect(f"file:{src}?mode=ro", uri=True)


def rows(con, path):
    cur = con.execute(open(path, encoding="utf-8").read().strip().rstrip(";"))
    return sorted(tuple(r) for r in cur.fetchall())


def main(a):
    if len(a) != 3:
        print(__doc__)
        return 2
    con = connect(a[0])
    trusted, candidate = rows(con, a[1]), rows(con, a[2])
    if trusted == candidate:
        print(f"MATCH: {len(trusted)} row(s)")
        return 0
    print("DIFFERENT")
    for r in [r for r in trusted if r not in candidate]:
        print("  only in trusted:  ", r)
    for r in [r for r in candidate if r not in trusted]:
        print("  only in candidate:", r)
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
