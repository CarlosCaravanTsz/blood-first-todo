import { Config, Context, Effect, Layer } from "effect"

export class Client extends Context.Service<Client>()("app/Client", {
  make: Effect.gen(function* () {
    const configured = yield* Config.String("HOST")
    return { host: Effect.succeed(configured).pipe(Effect.orDie) }
  })
}) {
  static readonly layer = Layer.effect(this, this.make)
}
