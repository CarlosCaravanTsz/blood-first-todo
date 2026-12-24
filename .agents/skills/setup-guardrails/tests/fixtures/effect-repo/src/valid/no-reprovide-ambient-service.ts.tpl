import { Context, Effect } from "effect"

export class Store extends Context.Service<Store, { readonly id: string }>()("app/Store") {}
declare const work: Effect.Effect<string, never, Store>
export const run = Effect.gen(function* () {
  const store = yield* Store
  return yield* work.pipe(Effect.provideService(Store, Store.of({ id: store.id + "-scoped" })))
})
