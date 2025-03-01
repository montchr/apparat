# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ root, ... }:
let
  color = root.color.types;
  fs = root.fs.types;
  net = root.net.types;
  num = root.num.types;
  secrets = root.secrets.types;
  typography = root.typography.types;
  user = root.user.types;
in
{
  inherit
    color
    fs
    net
    num
    secrets
    typography
    user
    ;

  inherit (color)
    hexColorType
    rgbChannelHex
    rgbChannelDec
    rgbHex
    rgbaHex
    ;

  inherit (fs) absolute-pathname filename pathname;

  inherit (net)
    cidrAddr
    cidrAddr4
    cidrAddr6
    hostLabel
    hostName
    ipAddr
    ipAddr4
    ipAddr6
    ;

  inherit (num)
    lowerBoundedInt
    uint
    boundedInt
    positive
    ;

  inherit (secrets)
    binary-cache-pubkey
    pgp-pubkey
    ssh-pubkey
    ssh-privkey
    wireguard-pubkey
    ;

  inherit (user) username;
}
