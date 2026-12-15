{
  description = "Dev shell for building the BipBip AES assignment report with latexmk";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (
        pkgs:
        let
          tex = pkgs.texlive.combine {
            inherit (pkgs.texlive)
              scheme-small
              latexmk
              ebgaramond
              fontaxes
              geometry
              hyperref
              enumitem
              titlesec
              microtype
              amsmath
              amsfonts
              booktabs
              caption
              float
              csquotes
              biblatex
              biber
              xurl
              pgf
              setspace
              fancyhdr
              etoolbox
              logreq
              xstring
              collection-fontsrecommended
              ;
          };
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [ tex ];
          };
        }
      );
    };
}
