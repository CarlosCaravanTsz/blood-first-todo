import { Data, Effect } from "effect"

class NotFound extends Data.TaggedError("NotFound")<{ readonly message: string }> {}
declare const load: Effect.Effect<string, unknown>
export const narrowed = load.pipe(Effect.mapError(() => new NotFound({ message: "missing" })))
