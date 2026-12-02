import Html

let minisweeper = baseHtml([
  baseHead(title: "minisweeper", styles: [.navbar, .projects]),
  .body([
    navbar(),
    .div(attributes: [.class("project-entry")], [
      projectHeader(title: "minisweeper", subtitle: "Minesweeper for macOS",
                    img: "/images/minisweeper_icon.png"),
      aImg("/images/minisweeper.jpg"),
      .p([
        .b(["Source code"]), " on ",
        .a(attributes: [.href("https://github.com/Gofake1/minisweeper")], ["GitHub"]),
        ".", .br,
        .b(["Install"]), " from the ",
        .a(attributes: [.href("https://itunes.apple.com/us/app/minisweeper/id1247207062")], ["Mac App Store"]),
        ".", .br,
        "Or download it ",
        .a(attributes: [.href("https://github.com/Gofake1/minisweeper/releases")], ["here"]),
        "."
      ]),
      .h2(["Changelog"]),
      .h4(["Version 1.0.2 - ", .span(attributes: [.class("project-date")], ["17 Sep. 2018"])]),
      .ul([
        .li(["Dark mode support"])
      ]),
      .h4(["Version 1.0.1 - ", .span(attributes: [.class("project-date")], ["7 Jan. 2018"])]),
      .ul([
        .li(["(Fix) Values for rows and columns were switched when saved in game options"])
      ]),
      .h4(["Version 1.0 - ", .span(attributes: [.class("project-date")], ["8 July 2017"])])
    ])
  ])
])
