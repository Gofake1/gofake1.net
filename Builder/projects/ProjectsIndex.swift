import Html

func projectsIndex(_ projects: [ProjectLi]) -> Node {
  return baseHtml([
    baseHead(title: "Gofake1 - Projects", styles: [.list, .navbar]),
    .body([
      navbar(selection: .projects),
      .div(attributes: [.class("list")], [
        .ul(.fragment(projects.map {
          .li([
            .h3([.a(attributes: [.href($0.href)], [.text($0.name)])]),
            .p([.text($0.subheading)])
          ])
        }))
      ])
    ])
  ])
}
