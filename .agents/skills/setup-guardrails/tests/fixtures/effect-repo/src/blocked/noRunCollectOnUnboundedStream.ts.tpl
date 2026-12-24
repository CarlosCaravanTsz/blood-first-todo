import { Schedule, Stream } from "effect"

export const everything = Stream.runCollect(Stream.repeat(Stream.make(1), Schedule.forever))
