# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.lib.functions.strings) test;
  inherit (inputs.cells.networking.modules) host;
  l = inputs.nixpkgs.lib // builtins;
  t = l.types;
in rec {
  # POSIX.1‐2017, 3.281 Portable Filename
  filename = l.mkOptionType {
    name = "POSIX portable filename";
    check = test "[0-9A-Za-z._][0-9A-Za-z._-]*";
    merge = l.mergeOneOption;
  };

  # POSIX.1‐2017, 3.2 Absolute Pathname
  absolute-pathname = l.mkOptionType {
    name = "POSIX absolute pathname";
    check = x: l.isString x && l.substring 0 1 x == "/" && pathname.check x;
    merge = l.mergeOneOption;
  };

  # POSIX.1-2017, 3.271 Pathname
  pathname = l.mkOptionType {
    name = "POSIX pathname";
    check = x: let
      # The filter is used to normalize paths, i.e. to remove duplicated and
      # trailing slashes.  It also removes leading slashes, thus we have to
      # check for "/" explicitly below.
      xs = l.filter (s: l.stringLength s > 0) (l.splitString "/" x);
    in
      l.isString x && (x == "/" || (l.length xs > 0 && l.all filename.check xs));
    merge = l.mergeOneOption;
  };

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
