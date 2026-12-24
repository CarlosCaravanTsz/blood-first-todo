import { Context, Effect } from "effect"

export class Store extends Context.Service<Store, { readonly id: string }>()("app/Store") {}
declare const work: Effect.Effect<string, never, Store>
export const make = Effect.gen(function* () {
  const services = yield* Effect.context<Store>()
  return { run: work.pipe(Effect.provideContext(services)) }
})
