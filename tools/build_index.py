#!/usr/bin/env python3
"""Build the index of packs from each pack's own guide, so nothing is listed by hand.

Reads the card (the first fenced block) in every checks/*/README.md and rules/*/README.md, then writes:
  - manifest.json
  - the tables between the BEGIN/END markers in README.md and AGENTS.md

Usage: python3 tools/build_index.py           write the files
       python3 tools/build_index.py --check   change nothing, exit 1 if a file is out of date
Needs Python 3 only.
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KINDS = {"agents": "agent", "rules": "rule", "checks": "check"}
STAGES = ["Before launch", "First paying customers", "Growing with a first data person"]
REPO_VERSION_FILE = os.path.join(ROOT, "VERSION")


def read_card(path):
    text = open(path, encoding="utf-8").read()
    m = re.search(r"```\n(name: .*?)\n```", text, re.S)
    if not m:
        raise SystemExit(f"{path}: no card (a fenced block starting with 'name:')")
    card, key = {}, None
    for line in m.group(1).split("\n"):
        k = re.match(r"^([a-z_]+): (.*)$", line)
        if k:
            key = k.group(1)
            card[key] = k.group(2).strip()
        elif key:
            card[key] += " " + line.strip()   # continuation line
    return card


def packs():
    found = []
    for folder, kind in KINDS.items():
        base = os.path.join(ROOT, folder)
        for name in sorted(os.listdir(base)):
            guide = os.path.join(base, name, "README.md")
            if os.path.isfile(guide):
                card = read_card(guide)
                card["_path"] = f"{folder}/{name}"
                card["_kind"] = kind
                found.append(card)
    return found


def stage_label(card):
    have = [s.strip() for s in card["stage"].split(",")]
    if len(have) == len(STAGES):
        return "All"
    return "From " + have[0][0].lower() + have[0][1:]


def manifest(all_packs):
    items = []
    for c in all_packs:
        items.append({
            "name": c["name"], "kind": c["_kind"], "path": c["_path"],
            "skill": c["_path"] + "/SKILL.md", "guide": c["_path"] + "/README.md",
            "summary": c["summary"], "use_when": c["ask"],
            "stages": [s.strip() for s in c["stage"].split(",")],
            "start_at": c["start_at"], "evidence": [e.strip() for e in c["evidence"].split(" | ")],
            "runs_on": c["runs_on"], "version": c["version"], "last_reviewed": c["last_reviewed"],
            "verify": c["check"], "background": c["post"],
        })
    return {
        "name": "data-foundations",
        "version": open(REPO_VERSION_FILE, encoding="utf-8").read().strip(),
        "site": "https://goagentdata.com", "entry_point": "AGENTS.md",
        "test_all": "bash tests/run_all.sh", "items": items,
    }


def table(kind, all_packs):
    rows = [c for c in all_packs if c["_kind"] == kind]
    if kind == "agent":
        out = ["| Agent | What it does | Stage |", "|---|---|---|"]
        out += [f"| [{c['name']}]({c['_path']}/README.md) | {c['summary']} | {stage_label(c)} |" for c in rows]
    elif kind == "rule":
        out = ["| Rule | The mistake it prevents | Stage |", "|---|---|---|"]
        out += [f"| [{c['name']}]({c['_path']}/README.md) | {c['summary']} | {stage_label(c)} |" for c in rows]
    else:
        out = ["| Check | The question it answers | Runs on | Stage |", "|---|---|---|---|"]
        out += [f"| [{c['name']}]({c['_path']}/README.md) | {c['summary']} | {c['runs_on']} | {stage_label(c)} |" for c in rows]
    return "\n".join(out)


def stage_table(all_packs):
    out = ["| Stage | Have these in place | Count |", "|---|---|---|"]
    for stage in STAGES:
        rows = [c for c in all_packs if c["_kind"] != "agent" and c["start_at"] == stage]
        names = ", ".join(f"[{c['name']}]({c['_path']}/README.md)" for c in rows)
        out.append(f"| {stage} | {names} | {len(rows)} |")
    return "\n".join(out)


def ask_table(all_packs):
    out = ["| The person asks about | Use |", "|---|---|"]
    out += [f"| {c['ask']} | `{c['_path']}` |" for c in all_packs]
    return "\n".join(out)


def fill(text, marker, body, path):
    pattern = re.compile(rf"(<!-- BEGIN:{marker} -->\n).*?(\n<!-- END:{marker} -->)", re.S)
    if not pattern.search(text):
        raise SystemExit(f"{path}: markers for {marker} not found")
    return pattern.sub(lambda m: m.group(1) + body + m.group(2), text)


def main():
    check = "--check" in sys.argv
    all_packs = packs()
    wanted = {}
    wanted["manifest.json"] = json.dumps(manifest(all_packs), indent=2) + "\n"
    readme = open(os.path.join(ROOT, "README.md"), encoding="utf-8").read()
    readme = fill(readme, "agents", table("agent", all_packs), "README.md")
    readme = fill(readme, "rules", table("rule", all_packs), "README.md")
    readme = fill(readme, "checks", table("check", all_packs), "README.md")
    readme = fill(readme, "stages", stage_table(all_packs), "README.md")
    wanted["README.md"] = readme
    agents = open(os.path.join(ROOT, "AGENTS.md"), encoding="utf-8").read()
    wanted["AGENTS.md"] = fill(agents, "ask", ask_table(all_packs), "AGENTS.md")
    stale = []
    for name, text in wanted.items():
        path = os.path.join(ROOT, name)
        current = open(path, encoding="utf-8").read() if os.path.exists(path) else ""
        if current != text:
            stale.append(name)
            if not check:
                open(path, "w", encoding="utf-8").write(text)
    if check and stale:
        print("out of date: " + ", ".join(stale) + ". Run: python3 tools/build_index.py")
        return 1
    print(f"{len(all_packs)} packs indexed" + ("" if check or not stale else ", updated " + ", ".join(stale)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
