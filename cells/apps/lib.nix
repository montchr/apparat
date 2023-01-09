cellArgs @ {
  inputs,
  cell,
}: let
  inherit (inputs.cells) lib;
  inherit (lib.modules) importTree;
  l = inputs.nixpkgs.lib // builtins;
in
  importTree ./lib (cellArgs // {inherit l;})
