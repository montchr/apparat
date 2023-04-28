# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells) lib filesystem secrets;
  inherit (lib.functions.ids) genid_uint31;
  inherit (filesystem.types) absolute-pathname;
  inherit (secrets.types) pgp-pubkey ssh-pubkey;
  inherit (cell.types) username;
  l = inputs.nixpkgs.lib // builtins;
  t = l.types;
in
  t.submodule ({config, ...}: {
    options = {
      home = l.mkOption {
        type = absolute-pathname;
        # homePrefix = ifThenElse isDarwin "/Users" "/home";
        default = "/home/${config.name}";
        defaultText = "/home/‹name›";
      };
      mail = l.mkOption {
        type = t.nullOr t.str;
        default = null;
      };
      name = l.mkOption {
        type = username;
        default = config._module.args.name;
      };
      pgp.pubkeys = l.mkOption {
        type = t.attrsOf pgp-pubkey;
        default = {};
        description = ''
          Set of user's PGP public keys.

          Modules supporting PGP may use well-known key names to define
          default values for options, in which case the well-known name
          should be documented in the respective option's description.
        '';
      };
      pubkey = l.mkOption {
        type = t.nullOr ssh-pubkey;
        default = null;
      };
      uid = l.mkOption {
        type = t.int;
        default = genid_uint31 config.name;
        defaultText = "genid_uint31 ‹name›";
      };
    };
  })
