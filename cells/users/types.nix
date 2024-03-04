# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.filesystem.types) filename;
  l = inputs.nixpkgs.lib // builtins;
in {
  # POSIX.1-2017, 3.216 Login Name
  username = l.mkOptionType {
    inherit (filename) check;
    name = "POSIX login name";
    merge = l.mergeOneOption;
  };
}
