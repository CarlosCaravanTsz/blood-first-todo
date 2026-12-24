# Changelog

## 1.1.0

Added: Effect lint for TypeScript projects that depend on `effect` (>= 4.1). Nothing changes for other repos.

- detect.py: `stacks[].effect` (enabled, spec, installed, lint_supported, ui, ui_evidence, ui_devtools) and a top-level `effect` summary. Effect UI = imports of `effect/ui*`.
- references/effect.md: pins, steps, the 17 error rules, the rules left off and why, Effect UI notes, upgrade procedure.
- scripts/install-effect.sh: installs scripts/lint-effect.mjs, tools/oxlint/anti-slop/ and .oxlintrc.effect.json (idempotent; `--ui`).
- templates/configs/typescript/effect/: oxlint config (anti-slop-effect, anti-slop, oxlint-plugin-effect, @enfect/oxlint, @effect/tsgo recommended preset) and the vendored anti-slop rules (K-Mistele/anti-slop@82550e3, MIT, UPSTREAM.md and LICENSE kept).
- templates/gates/typescript.gates: `lint-effect` gate (marked effect-only). templates/AGENTS-guardrails.md: `(Effect)` rows.
- tests: fixture repo (effect 4.2.1; server and Effect UI code), 41 checks, `tests/effect-lint.sh`; offline coverage check in selftest.sh.
- SKILL.md: effect step in 5, AGENTS row handling in 8, description mentions Effect.

Vendored rule sources and the fixture repo are stored as `*.tpl` so tools that scan the skill folder (tsc, knip, oxlint, detect.py) ignore them; `install-effect.sh` and `tests/materialize-fixture.sh` strip the suffix.

## 1.0.0

Initial release: generalizes setup-ts-quality-stack (TypeScript only) to a stack-aware kit for TS/JS, Python, Go and Rust.
