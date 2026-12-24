import { Data, Effect } from "effect"

class Boom extends Data.TaggedError("Boom")<{}> {}
export const typed = Effect.gen(function* () {
  yield* Effect.log("starting")
  return yield* new Boom()
})
export const helperThrows = Effect.gen(function* () {
  const parse = (text: string) => {
    if (text === "") throw new Error("empty")
    return text
  }
  return yield* Effect.try(() => parse("x"))
})
