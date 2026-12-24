import { Effect, Schedule } from "effect"

declare const fetchData: Effect.Effect<string, "Unavailable">
export const withTimes = Effect.retry(fetchData, { times: 3 })
export const withUpTo = Effect.retry(
  fetchData,
  Schedule.spaced("1 second").pipe(Schedule.upTo({ times: 3 }))
)
export const withTimeout = fetchData.pipe(
  Effect.retry(Schedule.spaced("1 second")),
  Effect.timeout("10 seconds")
)
