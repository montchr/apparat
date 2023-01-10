# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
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
