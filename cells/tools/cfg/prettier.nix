# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: {
  output = ".prettierrc.json";
  data = {};
  format = "json";
  packages = [inputs.nixpkgs.nodePackages.prettier];
}
