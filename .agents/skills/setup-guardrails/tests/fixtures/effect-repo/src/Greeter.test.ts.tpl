import { Effect, Schedule } from "effect"
import { expect, it } from "vitest"
import { Greeter, welcome } from "./Greeter.ts"

it("greets", async () => {
  const result = await Effect.runPromise(welcome("ada").pipe(Effect.provide(Greeter.layer)))
  expect(result).toBe("hello ada")
})

it("tests may use unbounded fan-out, unbounded retry and a throw inside a generator", async () => {
  const names = ["a", "b"]
  const program = Effect.gen(function* () {
    const results = yield* Effect.forEach(names, (name) => welcome(name), { concurrency: "unbounded" })
    if (results.length !== 2) throw new Error("expected two greetings")
    return results
  }).pipe(Effect.retry(Schedule.spaced("1 millis")), Effect.provide(Greeter.layer))
  expect(await Effect.runPromise(program)).toHaveLength(2)
})
