import { Cache, Effect } from "effect"

export const lookup = Effect.fn("lookup")(function* (id: string) {
  const cache = yield* Cache.make({ capacity: 10, lookup: (key: string) => Effect.succeed(key.length) })
  return yield* Cache.get(cache, id)
})
