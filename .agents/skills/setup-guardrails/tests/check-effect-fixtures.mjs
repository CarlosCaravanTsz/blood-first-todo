// Assert the Effect lint results against tests/fixtures/effect-repo/cases.tsv.
//   node check-effect-fixtures.mjs <lint-json> <cases.tsv>
// <lint-json> is the output of: node scripts/lint-effect.mjs -f json
import { readFileSync } from "node:fs"

const [jsonPath, casesPath] = process.argv.slice(2)
const raw = readFileSync(jsonPath, "utf8")
const report = JSON.parse(raw.slice(raw.indexOf("{")))
const toCode = (rule) => rule.replace(/^(.*)\/(.*)$/, "$1($2)")
const byFile = new Map()
for (const d of report.diagnostics) {
  const list = byFile.get(d.filename) ?? []
  list.push({ code: d.code, severity: d.severity })
  byFile.set(d.filename, list)
}
const problems = []
let checked = 0
for (const line of readFileSync(casesPath, "utf8").split("\n")) {
  if (line.trim() === "" || line.startsWith("#")) continue
  const [rule, kind, file] = line.split("|").map((s) => s.trim())
  const diags = byFile.get(file) ?? []
  const code = toCode(rule)
  const errors = diags.filter((d) => d.severity === "error")
  checked += 1
  if (kind === "blocked" && !errors.some((d) => d.code === code)) problems.push(file + ": expected error " + code + ", got [" + diags.map((d) => d.code).join(", ") + "]")
  else if (kind === "valid" && (errors.length > 0 || diags.some((d) => d.code === code))) problems.push(file + ": expected clean, got [" + diags.map((d) => d.severity + ":" + d.code).join(", ") + "]")
  else if (kind === "idiom" && errors.length > 0) problems.push(file + ": official idiom reports [" + errors.map((d) => d.code).join(", ") + "]")
  else if (kind === "quiet" && diags.some((d) => d.code === code)) problems.push(file + ": expected no " + code)
  else if (!["blocked", "valid", "idiom", "quiet"].includes(kind)) problems.push("bad kind in: " + line)
}
if (problems.length > 0) {
  console.log("effect fixtures FAIL (" + problems.length + " of " + checked + " checks)")
  for (const p of problems) console.log("  " + p)
  process.exit(1)
}
console.log("effect fixtures ok: " + checked + " checks (" + report.diagnostics.length + " diagnostics)")
