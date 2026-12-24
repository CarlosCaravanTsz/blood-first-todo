#!/usr/bin/env bash
# Self-test for the kit scripts: builds a throwaway repo, installs, probes, reruns.
#   bash tests/selftest.sh     (from the skill folder; needs git and bash)
set -euo pipefail
SKILL=$(cd "$(dirname "$0")/.." && pwd)
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
cd "$T"; git init -q repo; cd repo
git config user.email t@guardrails.invalid; git config user.name selftest; git config commit.gpgsign false
mkdir -p db/migrations src; printf -- '-- init\n' > db/migrations/0001_init.sql; printf 'ok\n' > src/a.txt
git add -A; git commit -qm init
fail() { echo "selftest FAIL: $*"; exit 1; }
bash "$SKILL/scripts/install.sh" "$SKILL" . >/dev/null
sed -i.bak 's|^migrations =.*|migrations = db/migrations|' .guardrails/config && rm .guardrails/config.bak
mkdir -p .githooks; cp "$SKILL/templates/hooks/githooks-pre-commit" .githooks/pre-commit; chmod +x .githooks/pre-commit
git config core.hooksPath .githooks
python3 "$SKILL/scripts/detect.py" . | grep -q '"hook_runner": "custom"' || fail "detect hook_runner"
python3 "$SKILL/scripts/detect.py" . | grep -q '"db/migrations"' || fail "detect migrations"
git add -A; git commit -qm "guardrails" || fail "clean commit blocked"
out=$(bash .guardrails/probe.sh 2>&1) || { echo "$out"; fail "probe"; }
echo "$out" | grep -q "probes: 6 ok, 0 wrong" || { echo "$out"; fail "probe count"; }
bash "$SKILL/scripts/install.sh" "$SKILL" . | grep -q "nothing changed" || fail "install not idempotent"
printf 'X=1\n' > .env; git add -f .env; git commit -qm leak --no-verify
bash .guardrails/hygiene.sh --range HEAD~1 >/dev/null 2>&1 && fail "range mode missed .env"
git reset -q --hard HEAD~1
printf '\n-- edit\n' >> db/migrations/0001_init.sql; git commit -qam edit --no-verify
SECRETS_OUT=$(bash .guardrails/hygiene.sh --range HEAD~1 2>&1) && fail "range mode missed migration edit"
echo "$SECRETS_OUT" | grep -q "FAIL forward-only-migration" || fail "wrong rule for migration edit"

# --- Effect lint, offline: coverage, detection, installer. A repo without effect gets nothing.
[ ! -e tools/oxlint ] && [ ! -e scripts/lint-effect.mjs ] && [ ! -e .oxlintrc.effect.json ] || fail "effect files in a non-Effect repo"
python3 "$SKILL/scripts/detect.py" . | python3 -c 'import json,sys; j=json.load(sys.stdin); assert j["effect"]=={"enabled":False,"roots":[],"ui_roots":[]}, j["effect"]' || fail "detect: non-Effect repo reports effect"
python3 "$SKILL/tests/effect-coverage.py" "$SKILL" || fail "effect coverage (rules without blocked and valid fixtures, or vendored files changed)"
FX="$T/effect-fixture"; bash "$SKILL/tests/materialize-fixture.sh" "$FX"
python3 "$SKILL/scripts/detect.py" "$FX" | python3 -c '
import json,sys
j=json.load(sys.stdin); s=j["stacks"][0]["effect"]
assert j["effect"]["enabled"] and j["effect"]["ui_roots"]==["."], j["effect"]
assert s["ui"] and s["lint_supported"] and s["spec"]=="4.2.1" and s["ui_evidence"].endswith(".ts"), s' || fail "detect: Effect UI fixture"
E="$T/effect-project"; mkdir -p "$E"; printf '{"name":"e","dependencies":{"effect":"4.2.1"}}\n' > "$E/package.json"
bash "$SKILL/scripts/install-effect.sh" "$SKILL" "$E" --ui | grep -q "created  .oxlintrc.effect.json" || fail "install-effect first run"
grep -q '"effecttsgo/experimental-api-usage": "off"' "$E/.oxlintrc.effect.json" || fail "install-effect --ui config"
bash "$SKILL/scripts/install-effect.sh" "$SKILL" "$E" | grep -q "nothing changed" || fail "install-effect not idempotent"
printf '\n' >> "$E/.oxlintrc.effect.json"; echo '// local' >> "$E/tools/oxlint/anti-slop/generic.ts"
out=$(bash "$SKILL/scripts/install-effect.sh" "$SKILL" "$E" | grep -v '^kept')
echo "$out" | grep -q "updated  tools/oxlint/anti-slop/generic.ts" || fail "install-effect did not restore an owned file"
echo "$out" | grep -q "oxlintrc" && fail "install-effect touched the seed config"
[ "$(grep -c 'experimental-api-usage": "warn"' "$SKILL/templates/configs/typescript/effect/oxlintrc.effect.json")" = 1 ] || fail "template default for experimental-api-usage"
# --- Effect lint, real run (network, Node >= 22.18): GUARDRAILS_SELFTEST_EFFECT=1
if [ "${GUARDRAILS_SELFTEST_EFFECT:-}" = 1 ]; then bash "$SKILL/tests/effect-lint.sh" || fail "effect lint fixtures"; fi
echo "selftest ok"
