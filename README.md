# Site generator for gofake1.net

Swift generates this website's HTML pages as well as other text artifacts.
Images and other binary assets are not in this repository; the generated pages
still reference them, so supply those separately when deploying.

This project produces a Swift tool (Builder). The Nix flake pins the
compiler, SwiftPM, system libraries, and Swift dependencies.

## Build with Nix

With Nix and flakes enabled, run from the repository root:

```sh
nix build
```

`result/` is the static document root, ready to copy to a web server. Building
fetches pinned dependencies first, then compiles and generates the site. Source
CSS and JavaScript are embedded in the HTML; Swift source and Markdown inputs
are not copied into the output.

Other outputs are available explicitly:

```sh
nix build .#site                       # same as the default build
nix build .#builder -o result-builder  # result-builder/bin/Builder
nix build .#toolchain -o result-tools  # Swift compiler and SwiftPM
nix shell .#toolchain --command swift package --version
nix run . -- Builder public --verbose  # generate into a writable directory
nix flake check                        # build and exercise the packaged generator/site
```

Nix includes Git-tracked files in a local flake. Add new source files to Git
before building, or use `nix build path:.` while working with untracked files.
Use `nix shell .#toolchain` to put the compiler and SwiftPM subcommands on `PATH`.

## Develop

```sh
nix develop
swift build
swift run Builder Builder public --verbose
python3 -m http.server --directory public 8000
```

The development shell supplies Swift, SwiftPM, pkg-config, libcmark, and Python
for checks and local previews. Nix supplies the macOS SDK; Xcode is not needed
for these builds. Outside Nix, install Swift 6 or later, pkg-config, and libcmark
development headers (`cmark` on Homebrew or `libcmark-dev` on Debian/Ubuntu).

The executable accepts ordinary filesystem paths, either relative or absolute:

```text
Builder <source-directory> <destination-directory> [--verbose]
```

Use this repository's `Builder` directory as the source. The destination and
its subdirectories are created as needed. `--verbose` prints output paths;
`--help` prints usage. Existing identical generated text files are left alone.

## Update dependencies

Commit both `flake.lock` and `Package.resolved` to preserve reproducibility.

* To update Nix packages, run `nix flake update nixpkgs`, then `nix flake check`.
* To update Swift dependencies, edit `Package.swift` as needed and run
  `nix develop --command swift package update`. Set `swiftpmDeps.hash` in
  `flake.nix` to `""`, run `nix build .#builder`, and replace it with the `got:`
  hash reported by Nix. Run `nix flake check` with the new hash before committing.
