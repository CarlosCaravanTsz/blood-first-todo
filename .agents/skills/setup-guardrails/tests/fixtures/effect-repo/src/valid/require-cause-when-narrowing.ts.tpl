import { Data, Effect } from "effect"

class NotFound extends Data.TaggedError("NotFound")<{ readonly message: string; readonly cause?: unknown }> {}
declare const load: Effect.Effect<string, unknown>
export const keepsCause = load.pipe(Effect.mapError((cause) => new NotFound({ message: "missing", cause })))
export const logsFirst = load.pipe(
  Effect.tapError((cause) => Effect.logError(cause)),
  Effect.mapError(() => new NotFound({ message: "missing" }))
)
