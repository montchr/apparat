# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  lib,
  super,
  root,
  ...
}:
let
  inherit (root.booleans) boolToYesNo;
  inherit (root.color) withHexPrefixes;
  inherit (super) codepoints;
  inherit (lib.generators) mkKeyValueDefault toKeyValue;
  inherit (builtins) isBool;

  makeThemeAttrs' = import ./lib/__makeThemeAttrs.nix;
in
{
  # @partial
  makeSymbolsMap = k: mkKeyValueDefault { } " " (codepoints.string k);

  /*
    Reshape a Base16 color scheme into attrs of hex color strings describing a
    kitty theme.

    Type: { ${base} :: String } -> { ${base} :: String }
  */
  makeThemeAttrs =
    colors:
    withHexPrefixes (makeThemeAttrs' {
      inherit colors;
    });

  /*
    Generate a kitty configuration string from an attrset.

    Type: { ${name} :: T } -> String

    @partial
  */
  makeConf = toKeyValue {
    listsAsDuplicateKeys = true;
    mkKeyValue =
      k: v:
      let
        v' = if isBool v then boolToYesNo v else v;
      in
      mkKeyValueDefault { } " " k v';
  };
}
