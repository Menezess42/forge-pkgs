{
  description = "DwarfForge custom packages";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        pythonPkgs = import ./python/default.nix { inherit pkgs system; };
      in {
        packages = {
          python = pythonPkgs.packages;
        };
      }
    );
}
