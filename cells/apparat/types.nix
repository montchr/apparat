# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later

{
  inputs,
  cell,
}: let
  inherit (inputs) cells;
  # inherit (inputs.cells) datatypes filesystem firefox fzf
  l = inputs.nixpkgs.lib // builtins;
  # inherit (cells.datatypes.lib) attrs booleans nums strings;
  inherit (cells.datatypes.types) nums;
  filesystem = cells.filesystem.types;
  networking = cells.networking.types;
  secrets = cells.filesystem.secrets;
in {
  inherit filesystem;
  inherit
    (filesystem)
    absolute-pathname
    filename
    pathname
    ;

  networking = l.flattenAttrs networking;
  inherit (networking.addrs) addr addr4 addr6 cidr cidr4 cidr6;
  inherit (networking.names) hostName;

  inherit nums;
  inherit
    (nums)
    lowerBoundedInt
    uint
    boundedInt
    positive
    ;
}
