cellArgs @ {
  inputs,
  cell,
}: let
  inherit (cell.modules) importLeaves;
in
  importLeaves ./lib cellArgs
