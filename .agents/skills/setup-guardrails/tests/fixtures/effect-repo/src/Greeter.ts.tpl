import { Context, Effect, Layer } from "effect"

export class Greeter extends Context.Service<Greeter, {
  readonly greet: (name: string) => Effect.Effect<string>
}>()("app/Greeter") {
  static readonly layer = Layer.succeed(Greeter, Greeter.of({ greet: (name) => Effect.succeed(`hello ${name}`) }))
}

export const welcome = Effect.fn("welcome")(function* (name: string) {
  const greeter = yield* Greeter
  return yield* greeter.greet(name)
})
