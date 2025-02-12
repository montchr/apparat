# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs) nixpkgs;
  inherit (inputs.cells) booleans color;
  inherit (booleans.lib) boolToYesNo;
  inherit (color.lib) withHexPrefixes;
  inherit (nixpkgs.lib.generators) mkKeyValueDefault toKeyValue;
  inherit (builtins) isBool;

  codepoints = import ./lib/codepoints.nix { inherit (nixpkgs) lib; };
  makeThemeAttrs' = import ./lib/makeThemeAttrs.nix;
in
{
  inherit codepoints;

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
