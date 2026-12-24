import { Schema } from "effect"
import { Html } from "effect/ui/html"
import { UiSchema } from "effect/ui"
import { ToastProvider } from "effect/ui/kit"

const PageMessage = UiSchema.TaggedEnum({
  ClickedSave: {}
})

export const Page = Html.component({
  name: "Page",
  model: Schema.Null,
  message: PageMessage
}).make({
  init: () => null,
  update: {
    ClickedSave: ($) =>
      $.send(ToastProvider, { _tag: "RequestedAdd", toast: { id: "saved", title: "Saved", type: "success" } })
  },
  view: (h) => h.button.on("click", PageMessage.ClickedSave()).children("Save")
})
