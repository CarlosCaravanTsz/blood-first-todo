<!-- setup-guardrails:begin (keep one copy; rerunning the skill updates this block in place) -->
## Guardrails

Run `bash .guardrails/check.sh fast` before every commit and `full` before asking for review. CI runs
the same commands and is the merge gate. Judgment rules: CODING_STANDARDS.md.

| Rule | Enforced by |
| --- | --- |
| No secrets or env files committed | `.guardrails/hygiene.sh` (forbidden-file, secret-scan), CI |
| Files stay under the token budget | `.guardrails/hygiene.sh` (token-budget) |
| Merged migrations are never edited | `.guardrails/hygiene.sh` (forward-only-migration) |
| (Effect) Retries are bounded, no `throw` in `Effect.gen`, errors keep their cause | `lint-effect` gate (anti-slop-effect/no-unbounded-retry, throw-in-effect-gen, require-cause-when-narrowing) |
| (Effect) Services come from `yield*`, never from parameters or re-provided context | `lint-effect` gate (anti-slop-effect/no-service-parameters, prefer-yield-service, anti-slop/no-reprovide-ambient-service, no-ordie-in-service-construction) |
| (Effect) No silent catch-all, eager acquire, unbounded concurrency, per-call cache or unbounded stream collect | `lint-effect` gate (effect/*) |
| (Effect) `Effect.run*` only at entrypoints and tests; secrets use `Config.Redacted` | `lint-effect` gate (enfect/effect-run-in-body, prefer-redacted-config) |
| (Effect) Tagged errors are recovered with `catchTag`; no `Effect.run*` inside an Effect | `lint-effect` gate (effecttsgo/*) |
| <!-- one row per gate in .guardrails/gates: rule -> gate name --> | |

When you correct the same mistake twice, encode it: add a gate, lint rule or type, then a row here.
<!-- setup-guardrails:end -->
