# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) cells;
  # inherit (inputs.cells) datatypes filesystem firefox fzf
  # l = inputs.nixpkgs.lib // builtins;
  # inherit (cells.datatypes.lib) attrs booleans nums strings;
  filesystem = cells.filesystem.types;
  networking = cells.networking.types;
  nums = cells.nums.types;
  secrets = cells.secrets.types;
  user = cells.users.types;
in {
  inherit
    filesystem
    networking
    nums
    secrets
    user
    ;

  inherit
    (filesystem)
    absolute-pathname
    filename
    pathname
    ;

  inherit
    (networking)
    cidrAddr
    cidrAddr4
    cidrAddr6
    hostLabel
    hostName
    ipAddr
    ipAddr4
    ipAddr6
    ;

  inherit
    (nums)
    lowerBoundedInt
    uint
    boundedInt
    positive
    ;

  inherit
    (secrets)
    binary-cache-pubkey
    pgp-pubkey
    ssh-pubkey
    ssh-privkey
    wireguard-pubkey
    ;

  inherit (user) username;
}
