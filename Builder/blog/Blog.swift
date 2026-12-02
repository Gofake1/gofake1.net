import Html
import HtmlCmarkSupport

func blog(_ post: Blog) -> Node {
  return baseHtml([
    baseHead(title: post.title, styles: [.blog, .navbar]),
    .body([
      navbar(),
      .div(attributes: [.class("blog-entry")], .fragment(try! markdown(post.markdown)))
    ])
  ])
}
