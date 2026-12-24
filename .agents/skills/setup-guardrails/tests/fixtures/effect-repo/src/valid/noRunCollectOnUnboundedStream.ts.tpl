import { Schedule, Stream } from "effect"

export const firstTen = Stream.runCollect(Stream.repeat(Stream.make(1), Schedule.forever).pipe(Stream.take(10)))
