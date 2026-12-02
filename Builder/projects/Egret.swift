import Html

let egret = baseHtml([
  baseHead(title: "egret", styles: [.navbar, .projects]),
  .body([
    navbar(),
    .div(attributes: [.class("project-entry")], [
      .h1(attributes: [.style(unsafe: "margin-bottom: 10px;")], ["egret"]),
      .h3(attributes: [.style(unsafe: "margin-top: 0;")], ["Web mail client"]),
      aImg("/images/egret.jpg"),
      .p([
        .b(["Source code"]), " on ",
        .a(attributes: [.href("https://github.com/Gofake1/egret")], ["GitHub"]), "."
      ])
    ])
  ])
])
