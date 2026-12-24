import { Effect } from "effect"

interface Handle { readonly close: () => void }
declare const openHandle: () => Handle
const handle = openHandle()
export const resource = Effect.acquireRelease(
  Effect.sync(() => handle),
  (h) => Effect.sync(() => h.close())
)
