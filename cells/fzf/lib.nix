# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) cells nixpkgs;
  inherit (cells.lib.functions) colors;
  inherit (nixpkgs.lib) concatStringsSep mapAttrsToList;
  inherit (nixpkgs.lib.generators) mkKeyValueDefault;
  makeThemeAttrs' = import ./lib/makeThemeAttrs.nix;
in rec {
  /*
  Convert a Base16 color scheme set into a string format suitable for setting
  fzf's `--color` option.

  Type: makeTheme :: AttrSet -> string
  */
  makeTheme = args: (concatStringsSep ","
    (mapAttrsToList
      (mkKeyValueDefault {} ":")
      (makeThemeAttrs args)));

  /*
  Reshape a Base16 color scheme into attrs of hex color strings describing a
  fzf theme.

  Type: makeThemeAttrs :: AttrSet -> AttrSet
  */
  makeThemeAttrs = args: colors.withHexPrefixes (makeThemeAttrs' args);
}
