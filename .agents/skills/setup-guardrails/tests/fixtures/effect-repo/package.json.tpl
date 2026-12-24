{
  "name": "effect-fixture",
  "private": true,
  "type": "module",
  "scripts": {
    "lint:effect": "node scripts/lint-effect.mjs",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "effect": "4.2.1"
  },
  "devDependencies": {
    "@effect/tsgo": "0.77.1",
    "@enfect/oxlint": "0.11.0",
    "@oxlint/plugins": "1.97.0",
    "oxlint": "1.97.0",
    "oxlint-plugin-effect": "0.32.4",
    "oxlint-tsgolint": "7.0.2009",
    "typescript": "7.0.2",
    "vitest": "5.1.2"
  }
}
