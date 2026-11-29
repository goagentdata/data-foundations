#!/usr/bin/env python3
"""Check that every metric file names the things a number needs before anyone trusts it.

Usage: python3 check_metric_files.py <file-or-folder> [...]
Needs Python 3 only. Reads files, changes nothing. Exit code 1 when a file is incomplete.
"""
import os
import re
import sys

REQUIRED = ["name", "version", "definition", "who_is_counted", "period", "decision", "owner", "source_of_truth"]
NESTED = {"who_is_counted": ["unit", "exclude"], "period": ["window", "time_zone"]}


def keys(text):
    top, nested, current = set(), {}, None
    for line in text.splitlines():
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        m = re.match(r"^([A-Za-z_][\w-]*):", line)
        if m:
            current = m.group(1)
            top.add(current)
            nested[current] = set()
            continue
        m = re.match(r"^\s+([A-Za-z_][\w-]*):", line)
        if m and current:
            nested[current].add(m.group(1))
    return top, nested


def check(path):
    top, nested = keys(open(path, encoding="utf-8").read())
    missing = [k for k in REQUIRED if k not in top]
    for parent, children in NESTED.items():
        if parent in top:
            missing += [f"{parent}.{c}" for c in children if c not in nested.get(parent, set())]
    return missing


def main(args):
    if not args:
        print(__doc__)
        return 2
    files = []
    for a in args:
        if os.path.isdir(a):
            files += sorted(os.path.join(a, f) for f in os.listdir(a) if f.endswith((".yaml", ".yml")))
        else:
            files.append(a)
    bad = 0
    for f in files:
        missing = check(f)
        if missing:
            bad += 1
            print(f"{os.path.basename(f)}: incomplete, missing {', '.join(missing)}")
        else:
            print(f"{os.path.basename(f)}: complete")
    print(f"{len(files)} checked, {bad} incomplete")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
