import { Effect } from "effect"

interface Handle { readonly close: () => void }
declare const openHandle: () => Handle
export const resource = Effect.acquireRelease(
  Effect.sync(() => openHandle()),
  (h) => Effect.sync(() => h.close())
)
