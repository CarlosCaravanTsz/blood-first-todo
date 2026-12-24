import { Config, Context, Effect, Layer } from "effect"

export class Client extends Context.Service<Client>()("app/Client", {
  make: Effect.gen(function* () {
    const host = yield* Config.String("HOST").pipe(Effect.orDie)
    return { host }
  })
}) {
  static readonly layer = Layer.effect(this, this.make)
}
