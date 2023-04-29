# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) cells dmerge;
  l = inputs.nixpkgs.lib // builtins;
in
  dmerge.merge
  cell.functions
  {
    apps = cells.apps.lib;
    types = l.genAttrs ["filesystem" "networking" "secrets" "users"] (n: cells.${n}.types);
  }
