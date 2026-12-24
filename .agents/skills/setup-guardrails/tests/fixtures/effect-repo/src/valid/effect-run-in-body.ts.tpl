import { Effect } from "effect"

declare const fetchUser: (id: string) => Effect.Effect<string>
export const getUser = (id: string) => fetchUser(id)
