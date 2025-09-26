{
  lib,
  self,
  inputs,
  ...
}:
{
  imports =
    lib.fileset.toList (
      inputs.globset.lib.globs ./. [
        "**/*.nix"
        "!default.nix"
      ]
    )
    ++ [ inputs.nix-unit.modules.flake.default ];

  perSystem =
    { ... }:
    {
      nix-unit.inputs = {
        inherit (inputs)
          nixpkgs
          nixpkgs-lib
          flake-parts
          devshell
          globset
          haumea
          nix-unit
          ;
      };
    };
}
