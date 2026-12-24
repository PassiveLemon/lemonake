{ lib, ... }:
let
  inherit (lib) packager; # Custom
in
{
  flake.overlays = {
    cpad = final: prev: {
      cpad = packager "cpad" ./package.nix prev;
    };
  };
}

