# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.systems.lib) isDarwin;
in {
  /*
  homePrefix _system_
  :: string -> string

  Get the standard user home directory prefix for a given system.
  */
  homePrefix = system:
    if (isDarwin system)
    then "/Users"
    else "/home";
}
