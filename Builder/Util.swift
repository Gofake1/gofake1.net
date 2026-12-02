import Atom
import Foundation
import Html

func string(_ path: String) -> String {
  let path = World.srcUrl.appendingPathComponent(path).path
  guard let data = World.fileManager.contents(atPath: path)
    else { fatalError(path) }
  return String(data: data, encoding: .utf8)!
}

func style(_ styles: [Style]) -> Html.ChildOf<Html.Tag.Head> {
  return .style(unsafe: styles.map({ styleValues[$0]! }).joined(separator: "\n"))
}

func serialize(html: Html.Node) -> (String) throws -> Void {
  return serialize(string: render(.document(html)))
}

func serialize(feed: Atom.Node) -> (String) throws -> Void {
  return serialize(string: "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
                           + render(feed))
}

func serialize(copy srcPath: String) -> (String) throws -> Void {
  return {
    let src = World.srcUrl.appendingPathComponent(srcPath)
    let dst = World.dstUrl.appendingPathComponent($0)
    World.print(dst)
    if World.fileManager.fileExists(atPath: dst.path) {
      try World.fileManager.removeItem(at: dst)
    }
    try World.fileManager.copyItem(at: src, to: dst)
  }
}

private let styleValues: [Style: String] = [
  .about: string("css/about.css"),
  .base: string("css/base.css"),
  .blog: string("css/blog.css"),
  .cse40175: string("css/cse40175.css"),
  .cse40175Index: string("css/cse40175Index.css"),
  .gallery: string("css/gallery.css"),
  .index: string("css/index.css"),
  .list: string("css/list.css"),
  .navbar: string("css/navbar.css"),
  .projects: string("css/projects.css"),
]

private func serialize(string: String) -> (String) throws -> Void {
  return {
    let dst = World.dstUrl.appendingPathComponent($0)
    World.print(dst)
    // Don't write to file if equivalent file already exists
    if World.fileManager.fileExists(atPath: dst.path) {
      let data = World.fileManager.contents(atPath: dst.path)
        ?? Data()
      let existingStr = String(data: data, encoding: .utf8)
      if string == existingStr {
        return
      }
    }
    if !World.fileManager.createFile(atPath: dst.path,
                                     contents: string.data(using: .utf8)) {
      throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno),
                    userInfo: ["path": dst.path])
    }
}
}
