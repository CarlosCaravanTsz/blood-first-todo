import { Effect } from "effect"

declare const inner: Effect.Effect<string>
export const outer = Effect.gen(function* () {
  const started = Effect.runPromise(inner)
  yield* Effect.log("started")
  return started
})
