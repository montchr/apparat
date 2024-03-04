# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.networking.modules) host;
  l = inputs.nixpkgs.lib // builtins;
  t = l.types;
in {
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
