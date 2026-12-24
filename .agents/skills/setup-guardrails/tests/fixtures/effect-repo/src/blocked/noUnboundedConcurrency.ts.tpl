import { Effect } from "effect"

declare const ids: ReadonlyArray<string>
declare const fetchOne: (id: string) => Effect.Effect<string>
export const all = Effect.forEach(ids, fetchOne, { concurrency: "unbounded" })
