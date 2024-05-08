# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs) cells;
  color = cells.color.constants;
  networking = cells.networking.constants;
  typography = cells.typography.constants;
in
{
  inherit color networking typography;
  inherit (typography) codepoints fontWeights;
}
