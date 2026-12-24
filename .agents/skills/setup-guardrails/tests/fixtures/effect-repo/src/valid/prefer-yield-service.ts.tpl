import { Context, Effect } from "effect"

export class Store extends Context.Service<Store, { readonly id: string }>()("app/Store") {}
export const make = Effect.gen(function* () {
  const store = yield* Store
  return { id: store.id }
})
