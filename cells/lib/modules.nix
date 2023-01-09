{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in rec {
  flattenTree = import ./modules/flattenTree.nix {inherit l;};
  rakeMapLeaves = import ./modules/rakeMapLeaves.nix {inherit l;};
  rakeLeaves = path: rakeMapLeaves path l.id;
  importTree = path: args: rakeMapLeaves path (p: import p args);
}
