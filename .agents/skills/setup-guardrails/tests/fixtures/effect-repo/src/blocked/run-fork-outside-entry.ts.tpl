import { Effect, Layer } from "effect"

declare const app: Layer.Layer<never>
export const start = () => Layer.launch(app).pipe(Effect.runFork)
