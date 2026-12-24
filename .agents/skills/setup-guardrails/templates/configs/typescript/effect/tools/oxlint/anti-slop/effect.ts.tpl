// Entry for the vendored anti-slop Effect rules (plugin name: anti-slop-effect).
// Written for setup-guardrails; the rules themselves are copied unchanged from K-Mistele/anti-slop@82550e3 (see UPSTREAM.md).
import { eslintCompatPlugin } from "@oxlint/plugins";

import { noOrDieInServiceConstructionRule } from "./effect/rules/no-ordie-in-service-construction.ts";
import { noServiceParametersRule } from "./effect/rules/no-service-parameters.ts";
import { noUnboundedRetryRule } from "./effect/rules/no-unbounded-retry.ts";
import { preferYieldServiceRule } from "./effect/rules/prefer-yield-service.ts";
import { requireCauseWhenNarrowingRule } from "./effect/rules/require-cause-when-narrowing.ts";
import { throwInEffectGenRule } from "./effect/rules/throw-in-effect-gen.ts";

export default eslintCompatPlugin({
	meta: { name: "anti-slop-effect" },
	rules: {
		"no-ordie-in-service-construction": noOrDieInServiceConstructionRule,
		"no-service-parameters": noServiceParametersRule,
		"no-unbounded-retry": noUnboundedRetryRule,
		"prefer-yield-service": preferYieldServiceRule,
		"require-cause-when-narrowing": requireCauseWhenNarrowingRule,
		"throw-in-effect-gen": throwInEffectGenRule,
	},
});
