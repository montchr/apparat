# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: let
  inherit (inputs.cells) lib;
  inherit (lib.bool) iif;
  inherit (lib.colors) asHexColors;
  inherit (lib.strings) boolToYesNo;
  inherit (l.generators) mkKeyValueDefault toKeyValue;
in rec {
  codepoints = import ./codepoints.nix {inherit l;};

  /*
  @partial
  */
  makeSymbolsMap = k: mkKeyValueDefault {} " " (codepoints.string k);

  /*
  makeThemeAttrs _colorValues_
  :: AttrSet -> AttrSet

  Reshape a Base16 color scheme into attrs of hex color strings describing a
  kitty theme.
  */
  makeThemeAttrs = args: asHexColors (import ./makeThemeAttrs.nix args);

  /*
  makeConf :: AttrSet -> string
  @partial

  Generate a kitty configuration string from an attrset.
  */
  makeConf = toKeyValue {
    listsAsDuplicateKeys = true;
    mkKeyValue = k: v: let
      v' = iif l.isBool v (boolToYesNo v) v;
    in
      mkKeyValueDefault {} " " k v';
  };
}
