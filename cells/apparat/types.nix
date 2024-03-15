# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) cells;

  color = cells.color.types;
  filesystem = cells.filesystem.types;
  networking = cells.networking.types;
  nums = cells.nums.types;
  secrets = cells.secrets.types;
  typography = cells.typography.types;
  user = cells.users.types;
in {
  inherit
    color
    filesystem
    networking
    nums
    secrets
    typography
    user
    ;

  inherit
    (color)
    hexColorType
    rgbChannelHex
    rgbChannelDec
    rgbHex
    rgbaHex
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
