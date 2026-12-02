{
  description = "Swift site generator and static output for gofake1.net";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./Package.swift
              ./Package.resolved
              ./Atom
              ./Builder
              ./Ccmark
              ./HtmlCmarkSupport
            ];
          };
          builder = pkgs.stdenv.mkDerivation {
            pname = "gofake1dotnet-builder";
            version = "1.0.0";
            inherit src;
            nativeBuildInputs = [
              pkgs.swift
              pkgs.swiftpm
              pkgs.pkg-config
            ];
            buildInputs = [ pkgs.cmark ];
            swiftpmDeps = pkgs.swiftPackages.fetchSwiftPMDeps {
              inherit src;
              hash = "sha256-JjTTQY7Tm8EgXe5xqxUQMifI46C1xllJVa4QHZLG2Nk=";
            };
            swiftpmFlags = [
              "--product"
              "Builder"
            ];
            installPhase = ''
              runHook preInstall
              install -Dm755 "$(swiftpmBinPath)/Builder" "$out/bin/Builder"
              runHook postInstall
            '';
            meta = {
              description = "Static site generator for gofake1.net";
              license = pkgs.lib.licenses.mit;
              mainProgram = "Builder";
              platforms = systems;
            };
          };
          site = pkgs.runCommand "gofake1.net" { nativeBuildInputs = [ builder ]; } ''
            Builder ${src}/Builder "$out"
          '';
        in
        {
          inherit builder site;
          default = site;
          toolchain = pkgs.symlinkJoin {
            name = "gofake1-swift-toolchain";
            paths = [
              pkgs.swift
              pkgs.swiftpm
            ];
          };
        }
      );

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.builder}/bin/Builder";
        };
      });

      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.swift
              pkgs.swiftpm
              pkgs.pkg-config
              pkgs.cmark
              pkgs.python3
            ];
          };
        }
      );

      checks = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          packages = self.packages.${system};
        in
        {
          site = pkgs.runCommand "gofake1-site-check" { nativeBuildInputs = [ pkgs.python3 ]; } ''
            python ${./tests/check-site.py} \
              --builder ${packages.builder}/bin/Builder \
              --source ${./Builder} \
              --site ${packages.site}
            touch "$out"
          '';
        }
      );
    };
}
