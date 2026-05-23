{
  description = "Japanese LaTeX environment using LuaLaTeX";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        tex = pkgs.texlive.withPackages (ps: with ps; [
          scheme-basic
          collection-langjapanese
          collection-latexrecommended
          collection-fontsrecommended
          latexmk
          luatexja
          haranoaji
	  type1cm
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.bashInteractive
            tex
            pkgs.texlab
          ];
      };
      }
    );
}
