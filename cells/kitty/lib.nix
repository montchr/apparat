# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) nixpkgs;
  inherit (datatypes.booleans) boolToYesNo;
  inherit (datatypes.colors) withHexPrefixes;
  inherit (nixpkgs.lib.generators) mkKeyValueDefault toKeyValue;
  inherit (builtins) isBool;

  datatypes = inputs.cells.datatypes.lib;

  codepoints = import ./lib/codepoints.nix {inherit (nixpkgs) lib;};
  makeThemeAttrs' = import ./lib/makeThemeAttrs.nix;
in {
  inherit codepoints;

  /*
  @partial
  */
  makeSymbolsMap = k: mkKeyValueDefault {} " " (codepoints.string k);

  /*
  Reshape a Base16 color scheme into attrs of hex color strings describing a
  kitty theme.

  Type: makeThemeAttrs :: AttrSet -> AttrSet
  */
  makeThemeAttrs = args: withHexPrefixes (makeThemeAttrs' args);

  /*
  Generate a kitty configuration string from an attrset.

  Type: makeConf :: AttrSet -> string
  @partial
  */
  makeConf = toKeyValue {
    listsAsDuplicateKeys = true;
    mkKeyValue = k: v: let
      v' =
        if isBool v
        then boolToYesNo v
        else v;
    in
      mkKeyValueDefault {} " " k v';
  };
}
