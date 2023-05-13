# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (cell) types;
  colorScheme = import ./modules/colorScheme.nix {
    inherit (inputs.nixpkgs) lib;
    inherit (types) hexColorType;
  };
in {
  inherit colorScheme;
}
