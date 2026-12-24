import { Effect } from "effect"

declare const job: Effect.Effect<void, "Failed">
export const logged = job.pipe(Effect.catch((error) => Effect.logError(error)))
