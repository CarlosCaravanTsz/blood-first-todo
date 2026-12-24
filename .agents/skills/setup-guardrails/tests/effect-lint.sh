#!/usr/bin/env bash
# Real run of the Effect lint pass on tests/fixtures/effect-repo. Needs network (npm install) and Node >= 22.18.
#   bash tests/effect-lint.sh
#   EFFECT_TSGO_VERSION=0.78.0 bash tests/effect-lint.sh     # try another @effect/tsgo before bumping its pin
set -euo pipefail
SKILL=$(cd "$(dirname "$0")/.." && pwd)
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
fail() { echo "effect-lint FAIL: $*"; exit 1; }
bash "$SKILL/tests/materialize-fixture.sh" "$T/repo"; cd "$T/repo"
git init -q; git config user.email t@guardrails.invalid; git config user.name effect-lint; git config commit.gpgsign false
printf 'node_modules\n' > .gitignore
npm install --no-audit --no-fund --save-exact >"$T/npm.log" 2>&1 || { tail -20 "$T/npm.log"; fail "npm install"; }
if [ -n "${EFFECT_TSGO_VERSION:-}" ]; then npm install --no-audit --no-fund --no-save "@effect/tsgo@$EFFECT_TSGO_VERSION" >>"$T/npm.log" 2>&1 || fail "npm install @effect/tsgo@$EFFECT_TSGO_VERSION"; fi
npx --no-install tsc --noEmit || fail "fixture does not typecheck"
bash "$SKILL/scripts/install.sh" "$SKILL" . >/dev/null
bash "$SKILL/scripts/install-effect.sh" "$SKILL" . --ui >/dev/null
printf 'L2  | lint-effect | fast | node scripts/lint-effect.mjs\n' >> .guardrails/gates
node scripts/lint-effect.mjs -f json >"$T/out.json" 2>"$T/err.txt" && fail "blocked fixtures were not reported (exit 0)"
node "$SKILL/tests/check-effect-fixtures.mjs" "$T/out.json" "$SKILL/tests/fixtures/effect-repo/cases.tsv" || fail "fixture expectations"
# the gate, as check.sh runs it: fails while blocked code exists, passes once it is gone
out=$(bash .guardrails/check.sh fast --only lint-effect 2>&1) && fail "check.sh passed with blocked code present"
echo "$out" | grep -q "anti-slop-effect(no-unbounded-retry)" || { echo "$out"; fail "gate output does not name the rule"; }
rm -rf src/blocked
bash .guardrails/check.sh fast --only lint-effect >"$T/gate.txt" 2>&1 || { cat "$T/gate.txt"; fail "check.sh failed without blocked code"; }
echo "effect-lint ok"
