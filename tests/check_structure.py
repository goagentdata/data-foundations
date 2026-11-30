#!/usr/bin/env python3
"""Check that every pack follows the layout in CONTRIBUTING.md. Python 3 only. Changes nothing."""
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import build_index  # noqa: E402

CARD_FIELDS = ["name", "summary", "ask", "runs_on", "stage", "start_at", "evidence", "business_model", "version", "last_reviewed", "license", "post", "check"]
problems = []


def problem(where, what):
    problems.append(f"{where}: {what}")


for card in build_index.packs():
    path = card["_path"]
    folder = os.path.join(ROOT, path)
    name = os.path.basename(path)
    for field in CARD_FIELDS:
        if not card.get(field):
            problem(path, f"card is missing '{field}'")
    if card.get("name") != name:
        problem(path, "card name differs from the folder name")
    if not re.match(r"^\d+\.\d+\.\d+$", card.get("version", "")):
        problem(path, "version is not in the form 0.1.0")
    if not re.match(r"^\d{4}-\d{2}-\d{2}$", card.get("last_reviewed", "")):
        problem(path, "last_reviewed is not a date in the form 2026-11-30")
    for stage in [s.strip() for s in card.get("stage", "").split(",")]:
        if stage not in build_index.STAGES:
            problem(path, f"unknown stage '{stage}'")
    if card.get("start_at") not in build_index.STAGES:
        problem(path, "start_at must be one stage")
    for item in card.get("evidence", "").split(" | "):
        if not item.strip().startswith(("file:", "text:")):
            problem(path, f"evidence item '{item.strip()}' must start with file: or text:")
    if not card.get("post", "").startswith("https://goagentdata.com/"):
        problem(path, "post must link to goagentdata.com")

    guide = open(os.path.join(folder, "README.md"), encoding="utf-8").read()
    if not guide.startswith(f"# {name}\n"):
        problem(path, "README.md must start with '# <folder name>'")
    if "in plain words" not in guide:
        problem(path, "README.md needs a section that explains it in plain words")
    if "## What it does not do" not in guide:
        problem(path, "README.md needs '## What it does not do'")

    skill_path = os.path.join(folder, "SKILL.md")
    if not os.path.isfile(skill_path):
        problem(path, "SKILL.md is missing")
    else:
        skill = open(skill_path, encoding="utf-8").read()
        m = re.match(r"^---\nname: (.+)\ndescription: (.+)\n---\n", skill)
        if not m:
            problem(path, "SKILL.md needs a header with name and description")
        else:
            if m.group(1) != name:
                problem(path, "SKILL.md name differs from the folder name")
            if not m.group(2).startswith("Use "):
                problem(path, "SKILL.md description should start with 'Use when' or 'Use for'")
        if "## Never" not in skill:
            problem(path, "SKILL.md needs a '## Never' section")

    code = [f for _, _, files in os.walk(folder) for f in files if f.endswith((".sql", ".py"))]
    if code and not os.path.isfile(os.path.join(folder, "sample", "expected-output.txt")):
        problem(path, "has code but no sample/expected-output.txt")

# Text rules across the repository.
for base, dirs, files in os.walk(ROOT):
    dirs[:] = [d for d in dirs if d not in (".git", "__pycache__")]
    for f in files:
        if not f.endswith((".md", ".sql", ".py", ".yaml", ".yml", ".sh", ".json", ".txt")):
            continue
        full = os.path.join(base, f)
        rel = os.path.relpath(full, ROOT)
        text = open(full, encoding="utf-8").read()
        if chr(0x2014) in text:
            problem(rel, "contains an em dash")
        if f.endswith(".md"):
            for link in re.findall(r"\]\(([^)#]+)\)", text):
                if not link.startswith(("http", "mailto:")) and not os.path.exists(os.path.join(base, link)):
                    problem(rel, f"broken link to {link}")

# The index must match the cards.
if subprocess.run([sys.executable, os.path.join(ROOT, "tools", "build_index.py"), "--check"], capture_output=True).returncode:
    problem("index", "manifest.json, README.md or AGENTS.md is out of date. Run: python3 tools/build_index.py")

if problems:
    print("\n".join(problems))
    print(f"{len(problems)} problem(s)")
    sys.exit(1)
print(f"structure ok: {len(build_index.packs())} packs")
