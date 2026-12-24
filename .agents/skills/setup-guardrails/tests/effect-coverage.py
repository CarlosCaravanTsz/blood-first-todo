#!/usr/bin/env python3
"""Offline checks for the Effect lint template. Usage: python3 effect-coverage.py <skill-dir>

1. Every rule set to "error" in .oxlintrc.effect.json has a blocked and a valid fixture row in cases.tsv.
2. Every fixture file in cases.tsv exists.
3. Vendored anti-slop files match the sha256 recorded in UPSTREAM.md.
"""
import hashlib
import json
import os
import re
import sys

skill = os.path.abspath(sys.argv[1])
eff = os.path.join(skill, "templates/configs/typescript/effect")
fixture = os.path.join(skill, "tests/fixtures/effect-repo")
errors = []

cfg = json.load(open(os.path.join(eff, "oxlintrc.effect.json")))
error_rules = sorted(r for r, level in cfg["rules"].items() if level == "error")
rows = [[c.strip() for c in l.split("|")] for l in open(os.path.join(fixture, "cases.tsv")) if l.strip() and not l.startswith("#")]
for rule in error_rules:
    kinds = {k for r, k, _ in rows if r == rule}
    for need in ("blocked", "valid"):
        if need not in kinds:
            errors.append("%s: no %s fixture" % (rule, need))
for r, k, f in rows:
    if not os.path.isfile(os.path.join(fixture, f + ".tpl")):
        errors.append("missing fixture file " + f)

up = os.path.join(eff, "tools/oxlint/anti-slop")
recorded = dict((m.group(1), m.group(3)) for m in re.finditer(r"^\| (\S+\.ts) \| (\S+) \| ([0-9a-f]{64}) \|$", open(os.path.join(up, "UPSTREAM.md")).read(), re.M))
if len(recorded) != 8:
    errors.append("UPSTREAM.md lists %d vendored files, expected 8" % len(recorded))
for rel, digest in recorded.items():
    actual = hashlib.sha256(open(os.path.join(up, rel + ".tpl"), "rb").read()).hexdigest()
    if actual != digest:
        errors.append("%s differs from the recorded upstream sha256" % rel)

if errors:
    print("effect coverage FAIL")
    for e in errors:
        print("  " + e)
    sys.exit(1)
print("effect coverage ok: %d error rules, %d fixture rows, %d vendored files" % (len(error_rules), len(rows), len(recorded)))
