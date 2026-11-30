#!/usr/bin/env python3
"""Data coverage report: which data-foundations packs are in place in a project, by stage.

Usage: python3 coverage.py <path-to-your-project> [--stage before-launch|first-paying-customers|growing]
Needs Python 3 only. Reads files, changes nothing. Without --stage it guesses the stage from the files
and says what the guess rests on, so a person can correct it.

It looks for evidence in files only. Things that live in the database (a read-only login, a history
table) may be in place without leaving a file, so those lines say "check in the database".
"""
import fnmatch
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MANIFEST = os.path.join(HERE, "..", "..", "manifest.json")
STAGES = ["Before launch", "First paying customers", "Growing with a first data person"]
KEYS = {"before-launch": 0, "first-paying-customers": 1, "growing": 2}
SKIP_DIRS = {".git", "node_modules", "__pycache__", ".venv", "venv", "dist", "build", "data-foundations",
             "docs", "content", "posts", "blog", "wiki", "site", "public"}   # writing about data is not evidence
TEXT_EXT = (".md", ".sql", ".yaml", ".yml", ".py", ".js", ".ts", ".tsx", ".rb", ".go", ".json", ".toml", ".txt", ".prisma")
PAYING_SIGNS = ["stripe", "paddle", "invoice", "subscription", "billing"]
GROWING_SIGNS = ["dbt_project.yml", "airflow", "dagster", "looker", "metabase", "evals/"]
IN_DATABASE = {"read-only-access", "keep-history", "customer-table"}


def walk(project):
    files = []
    for base, dirs, names in os.walk(project):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for n in names:
            files.append(os.path.relpath(os.path.join(base, n), project).replace(os.sep, "/"))
    return sorted(files)


def read(project, rel):
    if not rel.endswith(TEXT_EXT):
        return ""
    try:
        with open(os.path.join(project, rel), encoding="utf-8", errors="ignore") as f:
            return f.read(400_000)
    except OSError:
        return ""


def find(item, files, texts):
    kind, _, pattern = item.partition(":")
    if kind == "file":
        for rel in files:
            if fnmatch.fnmatch(rel, pattern) or fnmatch.fnmatch(rel, "*/" + pattern):
                return rel
    else:
        for rel, text in texts.items():
            if pattern.lower() in text.lower():
                return rel
    return None


def guess_stage(files, texts):
    code = {k: v for k, v in texts.items() if not k.endswith((".md", ".txt"))}   # prose mentions do not count
    blob = " ".join(files).lower() + " " + " ".join(t[:20000].lower() for t in code.values())
    growing = [s for s in GROWING_SIGNS if s in blob]
    paying = [s for s in PAYING_SIGNS if s in blob]
    if growing:
        return 2, "found " + ", ".join(growing)
    if paying:
        return 1, "found " + ", ".join(paying)
    return 0, "found no billing code and no data tooling"


def main(args):
    if not args or args[0].startswith("-"):
        print(__doc__)
        return 2
    project = args[0]
    if not os.path.isdir(project):
        print(f"not a folder: {project}")
        return 2
    files = walk(project)
    texts = {rel: read(project, rel) for rel in files}
    texts = {k: v for k, v in texts.items() if v}
    if "--stage" in args:
        key = args[args.index("--stage") + 1]
        if key not in KEYS:
            print("--stage must be one of: " + ", ".join(KEYS))
            return 2
        stage, why = KEYS[key], "given by you"
    else:
        stage, why = guess_stage(files, texts)

    items = [i for i in json.load(open(MANIFEST, encoding="utf-8"))["items"] if i["kind"] != "agent"]
    print(f"Data coverage report for {os.path.basename(os.path.abspath(project))}")
    print(f"Stage: {STAGES[stage]} ({why}). A person should confirm this.")
    due = have = 0
    gaps = []
    for n, name in enumerate(STAGES):
        rows = [i for i in items if i["start_at"] == name]
        print(f"\n{name}" + ("" if n <= stage else "  (later, not due yet)"))
        for i in rows:
            hit = next((h for h in (find(e, files, texts) for e in i["evidence"]) if h), None)
            if hit:
                state = f"in place     {hit}"
            elif i["name"] in IN_DATABASE and n <= stage:
                state = "no file found, check in the database"
            else:
                state = "missing" if n <= stage else "not yet"
            if n <= stage:
                due += 1
                have += 1 if hit else 0
                if not hit:
                    gaps.append(i)
            print(f"  {i['name']:<18} {state}")
    print(f"\nCovered: {have} of {due} due at this stage.")
    if gaps:
        print("Next, in this order:")
        for k, i in enumerate(gaps[:3], 1):
            print(f"  {k}. {i['name']}: {i['summary']}  ({i['path']})")
    else:
        print("Nothing due is missing. Run the checks on their schedule, and look again when the stage changes.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
