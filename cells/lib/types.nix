# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
  t = l.types;

  args = {inherit l t cell;};

  addrs = import ./types/addrs.nix args;
  keys = import ./types/keys.nix args;
  names = import ./types/names.nix args;
in rec {
  inherit (addrs) addr addr4 addr6 cidr cidr4 cidr6;
  inherit (keys) binary-cache-pubkey pgp-pubkey ssh-pubkey ssh-privkey wireguard-pubkey;
  inherit (names) hostname label username filename absolute-pathname pathname;

  uint = l.mkOptionType {
    name = "unsigned integer";
    check = x: l.isInt x && x >= 0;
    merge = l.mergeOneOption;
  };

  inherit
    (import ./types/composites.nix (args // {types = {inherit addrs keys names uint;};}))
    host
    net
    user
    ;

  # TODO(cdom): consider reworking this if it doesn't fit with our approach
  fileLocation = t.submodule {
    options = {
      # TODO(stockholm): user
      host = l.mkOption {
        type = host;
      };
      # TODO(stockholm): merge with ssl.privkey.path
      path = l.mkOption {
        type = t.either t.path t.str;
        apply = x:
          {
            path = toString x;
            string = x;
          }
          .${l.typeOf x};
      };
    };
  };
}
