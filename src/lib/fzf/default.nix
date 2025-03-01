# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ l, root, ... }:
let
  inherit (root.colors) withHexPrefixes;
  makeThemeAttrs' = import ./__makeThemeAttrs.nix;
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
