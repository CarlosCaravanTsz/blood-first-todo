import { Context, Effect } from "effect"

export class Store extends Context.Service<Store, { readonly save: (value: string) => Effect.Effect<void> }>()("app/Store") {}
export const pass = (store: Store, value: string) => [store, value] as const
