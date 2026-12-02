import Html

func blogIndex(_ posts: [BlogLi]) -> Node {
  return baseHtml([
    baseHead(title: "Gofake1 - Blog", styles: [.list, .navbar], content: [
      .link(attributes: [
        .href("feed.atom"),
        .init("type", "application/atom+xml"),
        .rel(.alternate),
        .title("Gofake1 - Blog")
      ])
    ]),
    .body([
      navbar(selection: .blog),
      .div(attributes: [.class("list")], [
        .ul(.fragment(posts.map {
          .li([
            .h3([.a(attributes: [.href($0.href)], [.text($0.title)])]),
            .p([.text($0.date)])
          ])
        }))
      ])
    ])
  ])
}
