# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: {
  data = {};
  output = "cog.toml";
  format = "toml";
  packages = [inputs.nixpkgs.cocogitto];
}
