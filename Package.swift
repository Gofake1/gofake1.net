// swift-tools-version:6.0
import PackageDescription

let package = Package(
  name: "gofake1.net",
  platforms: [.macOS(.v14)],
  products: [
    .library(name: "Atom", targets: ["Atom"]),
    .library(name: "HtmlCmarkSupport", targets: ["HtmlCmarkSupport"]),
    .executable(name: "Builder", targets: ["Builder"])
  ],
  dependencies: [
    .package(url: "https://github.com/pointfreeco/swift-html.git",
             exact: "0.5.0")
  ],
  targets: [
    .target(name: "Atom", path: "Atom"),
    .executableTarget(name: "Builder",
            dependencies: ["Atom", .product(name: "Html", package: "swift-html"),
                           "HtmlCmarkSupport"],
            path: "Builder",
            exclude: ["css", "js", "projects/subtube.html",
                      "blog/foodlog_1.md", "blog/lifx_remote_open_source.md",
                      "blog/nightlight_back_to_the_drawing_board.md",
                      "blog/nightlight_mutation_observer.md",
                      "blog/swift_static_sitegen.md"]),
    .systemLibrary(name: "Ccmark", path: "Ccmark", pkgConfig: "libcmark",
                   providers: [.brew(["cmark"]), .apt(["libcmark-dev"])]),
    .target(name: "HtmlCmarkSupport",
            dependencies: [.product(name: "Html", package: "swift-html"), "Ccmark"],
            path: "HtmlCmarkSupport")
  ]
)
