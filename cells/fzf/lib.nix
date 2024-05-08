# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs.cells.colors.lib) withHexPrefixes;
  l = inputs.nixpkgs.lib // builtins;
  makeThemeAttrs' = import ./lib/makeThemeAttrs.nix;
in
rec {
  /*
    Convert a Base16 color scheme set into a string format suitable for setting
    fzf's `--color` option.

    Type: { ${base} :: String } -> String
  */
  makeTheme =
    colors:
    (l.concatStringsSep "," (l.mapAttrsToList (l.mkKeyValueDefault { } ":") (makeThemeAttrs colors)));

  /*
    Reshape a Base16 color scheme into attrs of hex color strings describing a
    fzf theme.

    Type: { ${base} :: String } -> { ${base} :: String }
  */
  makeThemeAttrs =
    colors:
    withHexPrefixes (makeThemeAttrs' {
      inherit colors;
    });
}
