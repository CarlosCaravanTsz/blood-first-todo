#!/usr/bin/env python3
"""Self-test for the vendored kickoff scripts. Stdlib only."""
import json
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
PY = sys.executable


def run(args, env=None):
    return subprocess.run([PY, *args], cwd=HERE, env=env, text=True, capture_output=True)


def main() -> int:
    fails = 0

    ok = run(["contrast.py", "#171717", "#FAFAFB"])
    if ok.returncode != 0 or "WCAG" not in ok.stdout:
        print("FAIL contrast pass pair", ok.returncode, ok.stdout, ok.stderr)
        fails += 1
    else:
        print("PASS contrast accepts ink on near-white")

    bad = run(["contrast.py", "#777777", "#FFFFFF"])
    if bad.returncode == 0:
        print("FAIL contrast should reject #777 on white", bad.stdout)
        fails += 1
    else:
        print("PASS contrast rejects a weak gray pair")

    with tempfile.TemporaryDirectory() as tmp:
        env = os.environ.copy()
        env["NSD_HISTORY"] = os.path.join(tmp, "history.json")
        empty = run(["design_log.py", "check"], env=env)
        if empty.returncode != 0:
            print("FAIL design_log check on empty store", empty.stderr)
            fails += 1
        else:
            print("PASS design_log check on empty store")
        added = run([
            "design_log.py", "add", "--project", "demo",
            "--surface", "light", "--structure", "sidebar + dense grid",
            "--industry", "crm",
        ], env=env)
        if added.returncode != 0:
            print("FAIL design_log add", added.stdout, added.stderr)
            fails += 1
        else:
            print("PASS design_log add")
        listed = run(["design_log.py", "list", "--limit", "5"], env=env)
        if listed.returncode != 0 or "demo" not in listed.stdout:
            print("FAIL design_log list", listed.stdout, listed.stderr)
            fails += 1
        else:
            print("PASS design_log list")

        tokens = {
            "color": {
                "$type": "color",
                "text": {"primary": {"$value": "#171717"}},
                "surface": {"base": {"$value": "#FAFAFB"}},
            }
        }
        path = os.path.join(tmp, "tokens.json")
        with open(path, "w", encoding="utf-8") as fh:
            json.dump(tokens, fh)
        checked = run(["build_tokens.py", path, "--check"])
        if checked.returncode != 0:
            print("FAIL build_tokens --check", checked.stdout, checked.stderr)
            fails += 1
        else:
            print("PASS build_tokens --check")

    print("fails", fails)
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
