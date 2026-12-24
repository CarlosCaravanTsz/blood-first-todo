# Upstream

The rules in this folder are copied, unchanged, from anti-slop.

| Field | Value |
| --- | --- |
| Source | https://github.com/K-Mistele/anti-slop (fork of https://github.com/dmmulroy/anti-slop) |
| Commit | 82550e3682368fc31b4490c3891f6c6c8e07436c (2026-12-11) |
| License | MIT, Copyright (c) 2026 Dillon Mulroy; text in LICENSE |
| Vendored by | setup-guardrails 1.1.0 (CarlosCaravanTsz) |

## Files

Each file is byte-identical to the upstream path at that commit.

| Here | Upstream | sha256 |
| --- | --- | --- |
| effect/rules/no-ordie-in-service-construction.ts | src/effect/rules/no-ordie-in-service-construction.ts | 9574fce92a5af3dcd3691885595eb902d7fbdc5d715e46871604b1328d29f5d1 |
| effect/rules/no-service-parameters.ts | src/effect/rules/no-service-parameters.ts | 403e1d852f620bd43ef444939c9e89e219f56660afd5f463a80b4114219c64a3 |
| effect/rules/no-unbounded-retry.ts | src/effect/rules/no-unbounded-retry.ts | e9dacacdea16e83faa77cd573857a6100182546fca05b4ae68377d8df26bd920 |
| effect/rules/prefer-yield-service.ts | src/effect/rules/prefer-yield-service.ts | a0753c2833ee6086b01e5d2ccb7c34a915e122768566606ee7285547253a7b17 |
| effect/rules/require-cause-when-narrowing.ts | src/effect/rules/require-cause-when-narrowing.ts | 05469d7a8a55d9d21b1b806bf91809ae3531bda3318c51f16061957491e83336 |
| effect/rules/throw-in-effect-gen.ts | src/effect/rules/throw-in-effect-gen.ts | d5b9a6c6bb5b5ca98eab1d133e9ea7955ff06099409c5b428de5d287ced03aa8 |
| effect/shared/effect-modules.ts | src/effect/shared/effect-modules.ts | e7a4b411946e27a2508134deec4a6ce82b20678bc9dad40b1bed2b8ae3ecf877 |
| rules/no-reprovide-ambient-service.ts | src/rules/no-reprovide-ambient-service.ts | 00cde3de250b156d8af567c5f33e753d362081e02e4e1d0d8220a2bc12d2365a |

## Local files

| File | Why |
| --- | --- |
| effect.ts | Plugin entry "anti-slop-effect" with the six rules above. Replaces upstream src/effect/index.ts, which also loads rules this setup does not enable and wraps each rule with src/modes/wrap.ts (adds the "mode" and "base" options that limit reports to lines changed on the branch, and reports only the first line of a multi-line finding). Without the wrapper a rule always checks the whole file and reports its full node span. |
| generic.ts | Plugin entry "anti-slop" with the single rule no-reprovide-ambient-service. Replaces upstream src/index.ts for the same reason. |

## Code ported by upstream from other MIT projects

| File | Ported from |
| --- | --- |
| effect/rules/no-unbounded-retry.ts | cevr/effect-oxlint noUnboundedRetry (oxlint-plugin-effect 0.32.4, MIT) |
| effect/rules/throw-in-effect-gen.ts | mpsuesser/enfect throw-in-effect-gen (@enfect/oxlint 0.10.0, MIT, Copyright (c) 2026 Marc Suesser) |

## Update

1. Diff each file against the upstream path at the new commit; copy unchanged files, review changed ones.
2. Update the commit and the sha256 column.
3. Run the Effect fixtures of the setup-guardrails self-test.

Requires Node >= 22.18 and @oxlint/plugins at exactly the oxlint version.
