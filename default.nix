# default.nix - channel definition for my-pkgs
# adapted from: https://gist.github.com/nat-418/ce9b5e9f49c969538947d66924345bbe
let
  pkgs = import <nixpkgs> {};
in

{
  clockres = pkgs.callPackage ./pkgs/clockres/package.nix {};
  pil-git-scripts = pkgs.callPackage ./pkgs/pil-git-scripts/package.nix {};
}
