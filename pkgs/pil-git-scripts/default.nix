# default.nix
let
  nixpkgs = fetchTarball "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  pkgs = import nixpkgs { };
in
pkgs.callPackage ./package.nix { }
