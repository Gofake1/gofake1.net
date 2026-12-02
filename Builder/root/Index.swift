import Html

func index(_ script: String) -> Node {
  return baseHtml([
    baseHead(title: "Gofake1", styles: [.index]),
    .body(attributes: [.onresize(unsafe: "onresize()")], [
      .div(attributes: [.class("canvas-wrap")], [.canvas(attributes: [.id("canvas")], [])]),
      .div(attributes: [.class("center")], [
        .h3(["Gofake1"]),
        .p([.a(attributes: [.href("/blog/")], ["Blog"])]),
        .p([.a(attributes: [.href("/projects/")], ["Projects"])]),
        .p([.a(attributes: [.href("/about.html")], ["About"])]),
        .p([
          .a(attributes: [.href("mailto:david@gofake1.net")], ["Email"]),
          " (", .a(attributes: [.href("/files/gofake1_pub.asc")], ["pgp"]), ")"
        ])
      ]),
      .script(unsafe: script)
    ])
  ])
}
