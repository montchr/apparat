# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
  l,
}: let
  inherit (inputs.cells) lib;
  inherit (lib.colors) withHexPrefixes;
  inherit (l.generators) mkKeyValueDefault;
in rec {
  /*
  Convert a Base16 color scheme set into a string format suitable for setting
  fzf's `--color` option.

  Type: makeTheme :: AttrSet -> string
  */
  makeTheme = args: (l.concatStringsSep ","
    (l.mapAttrsToList
      (mkKeyValueDefault {} ":")
      (makeThemeAttrs args)));

  /*
  Reshape a Base16 color scheme into attrs of hex color strings describing a
  fzf theme.

  Type: makeThemeAttrs :: AttrSet -> AttrSet
  */
  makeThemeAttrs = args: withHexPrefixes (import ./makeThemeAttrs.nix args);
}
