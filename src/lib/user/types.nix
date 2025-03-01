# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ l, root, ... }:
let
  inherit (root.fs.types) filename;
in
{
  # POSIX.1-2017, 3.216 Login Name
  username = l.mkOptionType {
    inherit (filename) check;
    name = "POSIX login name";
    merge = l.mergeOneOption;
  };
}
