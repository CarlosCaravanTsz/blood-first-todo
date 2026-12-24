// Entry for the one vendored generic anti-slop rule (plugin name: anti-slop).
// Written for setup-guardrails; the rule is copied unchanged from K-Mistele/anti-slop@82550e3 (see UPSTREAM.md).
import { eslintCompatPlugin } from "@oxlint/plugins";

import { noReprovideAmbientServiceRule } from "./rules/no-reprovide-ambient-service.ts";

export default eslintCompatPlugin({
	meta: { name: "anti-slop" },
	rules: {
		"no-reprovide-ambient-service": noReprovideAmbientServiceRule,
	},
});
