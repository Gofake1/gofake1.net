import Html

let about = baseHtml([
  baseHead(title: "Gofake1 - About", styles: [.about, .navbar]),
  .body([
    navbar(),
    .div(attributes: [.class("about")], [
      .h3(["About"]),
      .p([
        "I'm David Wu, iOS/macOS/web developer in Atlanta.", .br, "Contact me at ",
        .a(attributes: [.href("mailto:david@gofake1.net")], ["david@gofake1.net"]), "."
      ]),
      .h4(["Education"]),
      .p(["Computer Science, B.S, University of Notre Dame"]),
      .h4(["Projects"]),
      .p(["I designed and implemented:"]),
      .ul([
        .li([.a(attributes: [.href("/projects/nightlight.html")], ["Nightlight"])]),
        .li([.a(attributes: [.href("/projects/lifx_remote.html")], ["Remote Control for LIFX"])]),
        .li([.a(attributes: [.href("/projects/foodlog.html")], ["Foodlog"])])
      ]),
      .p(["See more on ", .a(attributes: [.href("https://github.com/Gofake1")], ["GitHub"]), "."]),
      .hr,
      .p(attributes: [.style(unsafe: "margin: revert")], ["Résumé available on request."])
    ])
  ])
])
