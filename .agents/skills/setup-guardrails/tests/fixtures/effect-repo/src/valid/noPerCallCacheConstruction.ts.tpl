import { Cache, Context, Effect, Layer } from "effect"

export class Lengths extends Context.Service<Lengths, { readonly of: (id: string) => Effect.Effect<number> }>()("app/Lengths") {
  static readonly layer = Layer.effect(
    Lengths,
    Effect.gen(function* () {
      const cache = yield* Cache.make({ capacity: 10, lookup: (key: string) => Effect.succeed(key.length) })
      return Lengths.of({ of: (id) => Cache.get(cache, id) })
    })
  )
}
