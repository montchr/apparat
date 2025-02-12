# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (C) 2019-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
# Source: <https://github.com/divnix/digga/blob/0595ae70cdb5ccf1ab031199fe98551c4b378bd9/src/generators.nix>
{
  l,
  inputs,
  cell,
}:
/*
  Build a `homeConfigurations` attribute from a set of NixOS or nix-darwin
  system configurations.
*/
configs: l.foldl (acc: c: acc // (cell.lib.userConfigsFrom c)) { } (l.attrValues configs)
