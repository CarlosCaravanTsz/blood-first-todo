import { Effect } from "effect"

export const boom = Effect.gen(function* () {
  yield* Effect.log("starting")
  throw new Error("unreachable by the type system")
})
