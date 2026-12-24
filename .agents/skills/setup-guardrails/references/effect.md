# Effect lint (TypeScript projects that depend on effect)

Load only when the plan has `stacks[].effect.enabled`. Applies per stack root with that key.
`effect.lint_supported` false (Effect < 4.1; oxlint-plugin-effect needs >= 4.1.0 < 5): record "skip: effect < 4.1" and stop.
null (version not readable, e.g. a catalog entry): read `node_modules/effect/package.json` first.

Requires Node >= 22.18 (the anti-slop rules load as TypeScript; tested on Node 24.22.3 only) and not Linux
musl (the @effect/tsgo oxlint build does not support it; tested on Linux x64 glibc only). Pins verified on npm 2026-12-13.

## Pins

| Package | Version | Note |
| --- | --- | --- |
| oxlint | 1.97.0 | @effect/tsgo 0.77.1 supports oxlint 1.96.0 and 1.97.0 only |
| @oxlint/plugins | 1.97.0 | must equal the oxlint version exactly |
| oxlint-tsgolint | 7.0.2009 | the only version @effect/tsgo 0.77.1 supports |
| @effect/tsgo | 0.77.1 | supports TypeScript 7.0.2, 7.1.0-beta, 7.1.1-rc, 7.2.0-dev.20261210.1. 0.78.0 (published 2026-12-13) has the same matrix and passes the fixtures; not pinned yet |
| typescript | 7.0.2 | keep the project's version if it is in the matrix above |
| oxlint-plugin-effect | 0.32.4 | cevr, MIT. Peer: effect >= 4.1.0 < 5 |
| @enfect/oxlint | 0.11.0 | mpsuesser, MIT. Brings its own effect 4.1.7 (nested; harmless) |
| effect | the project's | fixtures use 4.2.1 |

anti-slop rules are vendored, not installed: K-Mistele/anti-slop@82550e3, MIT, see
`templates/configs/typescript/effect/tools/oxlint/anti-slop/UPSTREAM.md`.

## Steps

1. Install the pins as devDependencies at the lint root, exact flag of the package manager
   ([typescript.md](typescript.md#package-managers)). Monorepo with an isolated linker: the lint root, not each workspace.
   `npm i -D -E oxlint@1.97.0 @oxlint/plugins@1.97.0 oxlint-tsgolint@7.0.2009 @effect/tsgo@0.77.1 oxlint-plugin-effect@0.32.4 @enfect/oxlint@0.11.0`
   The project already has oxlint at another version: move it to 1.97.0 only if `check.sh fast` stays green.
2. `bash SKILL/scripts/install-effect.sh SKILL <project-dir>`, plus `--ui` when `effect.ui` is true.
   It writes scripts/lint-effect.mjs and tools/oxlint/anti-slop/ (owned: overwritten on upgrade) and
   .oxlintrc.effect.json (seed: never overwritten). `--ui` creates the config with
   `effecttsgo/experimental-api-usage` "off" (Effect UI uses experimental APIs by design); otherwise "warn".
   Rerun after every pin bump; the repo formatter then restores the formatting of the owned files (step 6 of SKILL.md).
3. Add the script `"lint:effect": "node scripts/lint-effect.mjs"` to package.json (knip reads it).
4. Add the gate line marked `# effect-only` from templates/gates/typescript.gates to .guardrails/gates.
5. Make the other gates tolerate the new files:

| Gate | Change |
| --- | --- |
| format | add `tools/oxlint/**` to .prettierignore (oxfmt reads it) or the formatter's ignore; format the other new files |
| base lint (.oxlintrc.json) | add `tools/oxlint/**` to ignorePatterns |
| knip | `"ignore": ["tools/oxlint/**"]` and `"ignoreDependencies": ["@enfect/oxlint", "@oxlint/plugins", "oxlint-plugin-effect"]` |
| typecheck, depcruise | nothing when they only cover src; otherwise exclude tools/oxlint |
| hygiene | nothing: the largest vendored file is 15,248 bytes (budget 22,000) |

6. tsconfig has the `@effect/language-service` plugin: set `"diagnostics": false` so Effect findings print once, from lint.
7. Add the project's own entrypoints (server main, route handlers, worker entries) to the second
   `overrides` entry of .oxlintrc.effect.json (the `enfect/effect-run-in-body` allowlist). Default: `**/main.ts`, `**/main.tsx`, `**/main.mts` and test files.
8. `bash .guardrails/check.sh fast --only lint-effect`. Legacy findings: scope the rule off for that directory in
   `overrides` and list the directory in the report. Never delete a rule.

**Done when:** the gate passes, `git diff` shows no removed rule, and one blocked example per rule family fails (below).

## Rules enabled

Level is error. "Off in tests" = the override in .oxlintrc.effect.json (`*.test.*`, `*.spec.*`, test/, tests/, __tests__/).

| Rule | Blocks | Fix | Scope |
| --- | --- | --- | --- |
| anti-slop-effect/no-unbounded-retry | retry schedule with no bound (Effect.retry, Stream.retry). Accepts `times`, `Schedule.upTo`, `Schedule.max(..., recurs)`, a later `Effect.timeout` | add a bound | production; off in tests |
| anti-slop-effect/require-cause-when-narrowing | `mapError`/`catch`/`orElse` that replaces the error with a new typed error and drops the cause | pass the cause, or `tapError` first | all |
| anti-slop-effect/throw-in-effect-gen | `throw` that runs in the generator itself (helpers, callbacks and `Effect.try` are fine) | `return yield* new MyError()` | off in tests |
| anti-slop-effect/no-ordie-in-service-construction | `Effect.orDie` while a service is built in `make` | keep the error in the layer type | all |
| anti-slop-effect/no-service-parameters | a service, Context, Layer or ManagedRuntime passed as a parameter (service class declared in the same file) | `yield*` the service | all |
| anti-slop-effect/prefer-yield-service | `Effect.context()` captured, then re-provided | `yield*` the service | all |
| anti-slop/no-reprovide-ambient-service | `provideService(S, yield* S)` | delete the provide | all |
| effect/noSilentCatchAll | `Effect.catch(() => Effect.void)` | log the cause or recover a typed error | all |
| effect/noEagerAcquire | `acquireRelease` whose acquire returns a resource built before it runs | build inside acquire | all |
| effect/noUnboundedConcurrency | `concurrency: "unbounded"` on a collection that can grow | a finite number | off in tests |
| effect/noPerCallCacheConstruction | `Cache.make` / `Effect.cached*` inside an Effect operation (verified: `Effect.fn`); not inside a layer's `Effect.gen` | build once in the owning layer | all |
| effect/noRunCollectOnUnboundedStream | `Stream.runCollect` of `repeat`/`fromQueue`/PubSub without `take*`/`timeout` | terminate or use `runForEach`/`runDrain` | all |
| enfect/effect-run-in-body | `Effect.runSync/runPromise/runFork`, including the bare reference in `.pipe(Effect.runFork)` | return the Effect; run it at the entry | off in entrypoints and tests |
| enfect/prefer-redacted-config | `Config.String("apiKey")` for secret-looking keys | `Config.Redacted` | all |
| effecttsgo/catch-all-tag-dispatch-to-catch-tag | `Effect.catch` with a `_tag` switch | `Effect.catchTag` | all (raised from warn) |
| effecttsgo/catch-if-tag-to-catch-tag | `catchIf(e => e._tag === ...)` | `Effect.catchTag` | all (raised from warn) |
| effecttsgo/run-effect-inside-effect | `Effect.run*` inside `Effect.gen`/`Effect.fn` | `yield*` the Effect | all (raised from warn) |

The rest of @effect/tsgo's `recommended` preset stays as shipped (errors for type-level mistakes, warnings for style).
Warnings do not fail the gate; review them before promoting one to error (see Promote a warning).

## Not enabled

Checked against the fixtures on 2026-12-13 where a result is quoted.

| Rule | Why not |
| --- | --- |
| effect/noUnboundedRetry (cevr) | reports bounded retries: `Schedule.upTo` and retry + `Effect.timeout` both fail. Use anti-slop-effect/no-unbounded-retry |
| anti-slop-effect/no-manual-tagged-construction | reports the official Effect UI idiom `$.send(ToastProvider, { _tag: "RequestedAdd", ... })` |
| anti-slop-effect/require-service-make-layer | reports a `Context.Service` with a static `layer` built by `Layer.succeed` |
| anti-slop-effect/no-test-code-in-src | reports colocated tests (`src/*.test.ts`), the project's layout |
| enfect/prefer-option-over-null | reports every `T \| null`, including DOM types such as `HTMLElement \| null` |
| effect/noDynamicImports | policy rule: limits `import()` to named lazy boundaries. Bundler code splitting is the project's call |
| Style and name heuristics (mysterious-name, long-function, loops, ternary depth, filter-map, spacing) | taste, not defects; high noise on existing code |
| LLM-judged (Jev) and diff rules | need a decision model and credentials, cost per run, not deterministic |
| The rest of @effect/tsgo style, antipattern, strict and maintainers presets | duplicates of the above or opinion; promote one only after reviewing its findings |

## Promote a warning

1. Review its reports in the intended scope. Record one real finding.
2. Set `effecttsgo/<rule>` to "error" in .oxlintrc.effect.json under `rules` (or a narrow override).
3. Add a blocked and a valid case to the project's lint tests, or confirm by hand that the finding fails the gate and a legitimate case passes.

## Effect UI

Detected by imports of `effect/ui`, `effect/ui/html` or `effect/ui/kit`. The fixtures cover these idioms and they pass:
`$.send(ToastProvider, { _tag: "RequestedAdd", ... })`, `Layer.launch(BrowserHost.mount(Root, {}, el)).pipe(Effect.runFork)` in
src/main.ts, `Context.Service` with a static `layer`, colocated `src/*.test.ts`.
@effect/ui-devtools needs no lint change.

## Verify

~~~bash
bash SKILL/tests/effect-lint.sh                        # needs network; fixture repo, 41 checks
EFFECT_TSGO_VERSION=0.78.0 bash SKILL/tests/effect-lint.sh   # try another @effect/tsgo before bumping its pin
~~~

In the project, add one scratch violation per rule family, watch `check.sh fast --only lint-effect` fail naming the rule, then revert:
a retry with `Schedule.spaced("1 second")` only (anti-slop-effect/no-unbounded-retry), `Effect.catch(() => Effect.void)` (effect/noSilentCatchAll),
`Effect.runSync(x)` in a non-entry file (enfect/effect-run-in-body), `Effect.runPromise` inside `Effect.gen`
(effecttsgo/run-effect-inside-effect). The full blocked and valid case for every rule is in
tests/fixtures/effect-repo/src/blocked and src/valid (files carry a .tpl suffix so tsc, linters and detect.py ignore the skill folder; tests/materialize-fixture.sh strips it).

## Upgrade pins

1. Re-verify versions on npm. @oxlint/plugins = oxlint exactly; both inside the @effect/tsgo matrix.
2. Run the Verify command with the candidate versions in tests/fixtures/effect-repo/package.json.tpl.
3. Update the Pins table, the fixture package.json and the gate commands; rerun install-effect.sh in each project.

## AGENTS rows

Rows marked (Effect) in templates/AGENTS-guardrails.md stay only when the gate exists.
