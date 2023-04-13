# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  pkgs' = inputs.nixpkgs;
in {
  data = {};
  output = "cog.toml";
  format = "toml";
  packages = [pkgs'.cocogitto];
}
