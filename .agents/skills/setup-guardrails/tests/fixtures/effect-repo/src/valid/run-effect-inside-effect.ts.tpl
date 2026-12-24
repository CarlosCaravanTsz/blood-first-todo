import { Effect } from "effect"

declare const inner: Effect.Effect<string>
export const outer = Effect.gen(function* () {
  const value = yield* inner
  yield* Effect.log("done")
  return value
})
