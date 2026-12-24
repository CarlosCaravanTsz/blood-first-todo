import { Context, Effect } from "effect"

export class Store extends Context.Service<Store, { readonly save: (value: string) => Effect.Effect<void> }>()("app/Store") {}
export const save = (value: string) =>
  Effect.gen(function* () {
    const store = yield* Store
    return yield* store.save(value)
  })
