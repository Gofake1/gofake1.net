import Html

func aImg(_ src: String) -> Node {
  return .a(attributes: [.href(src)], [.img(attributes: [.src(src)])])
}

func appStore(_ url: String) -> Node {
  return .div(attributes: [.style(unsafe: "margin-top: 1em; text-align: center;")], [
    .a(attributes: [.href(url)], [.img(attributes: [.src("/images/app_store_badge.svg")])])
  ])
}

func baseHead(title: String, styles: [Style],
              content: [ChildOf<Tag.Head>] = [])
-> ChildOf<Tag.Html> {
  return .head(.fragment([
    .title(title),
    .link(attributes: [
      .rel(.init(rawValue: "mask-icon")), .href("/images/safari-pinned-tab.svg"),
      .init("color", "#383838")
    ]),
    .meta(contentType: .html),
    .meta(name: "viewport", content: "width=device-width, initial-scale=1"),
    style([.base] + styles)
  ] + content))
}

func baseHtml(_ content: [ChildOf<Tag.Html>]) -> Node {
  return .html(attributes: [.lang(.en)], .fragment(content))
}

func footer(_ content: [Node]) -> Node {
  return .div(attributes: [.style(unsafe: "font-size: 12px; text-align: center;")], .fragment(content))
}

func galleryX(_ imgs: [String], _ thumbs: [String]) -> Node {
  return .div(attributes: [.class("gallery-x")], .fragment(zip(imgs, thumbs).map {
    .div(attributes: [.class("gallery-item")], [.a(attributes: [.href($0)], [.img(attributes: [.src($1)])])])
  }))
}

func macAppStore(_ url: String) -> Node {
  return .div(attributes: [.style(unsafe: "margin-top: 1em; text-align: center;")], [
    .a(attributes: [.href(url)], [.img(attributes: [.src("/images/mac_app_store_badge.svg")])])
  ])
}

func navbar(selection: NavbarSelection = .none) -> Node {
  let selected: (NavbarSelection) -> [Attribute<Tag.A>] = {
    selection == $0 ? [.class("selected")] : []
  }
  return .div(attributes: [.class("navbar")], [
    .h3(attributes: [.class("logo")], [
      .a(attributes: [.href("/")], ["Gofake1"])
    ]),
    .ul([
      .li([.a(attributes: selected(.blog) + [.href("/blog/")], ["Blog"])]),
      .li([.a(attributes: selected(.projects) + [.href("/projects/")], ["Projects"])]),
      .li([
        .a(attributes: [.href("mailto:david@gofake1.net")], ["Email"]),
        " (", .a(attributes: [.href("/files/gofake1_pub.asc")], ["pgp"]), ")"
      ])
    ])
  ])
}

func projectHeader(title: String, subtitle: String, img: String) -> Node {
  return .div(attributes: [.class("project-header")], [
    .div(attributes: [.class("project-text-wrapper")], [
      .h1([.text(title)]),
      .h3([.text(subtitle)])
    ]),
    .div(attributes: [.class("project-appicon-wrapper")], [
      .img(attributes: [.class("project-appicon"), .src(img)])
    ])
  ])
}
