# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ root, ... }:
let
  inherit (root.systems) isDarwin;
in
{
  /*
    Get the standard user home directory prefix for a given system.

    Type: String -> String
  */
  homePrefix = system: if (isDarwin system) then "/Users" else "/home";
}
