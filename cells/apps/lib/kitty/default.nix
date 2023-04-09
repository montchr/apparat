# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  super,
  ...
}: let
  inherit (inputs.cells.lib) lib;
  inherit (lib.colors) withHexPrefixes;
  inherit (lib.strings) boolToYesNo;
  inherit (l.generators) mkKeyValueDefault toKeyValue;
in {
  /*
  @partial

  FIXME: docs
  */
  makeSymbolsMap = k: mkKeyValueDefault {} " " (super.codepoints.string k);

  /*
  Reshape a Base16 color scheme into attrs of hex color strings describing a
  kitty theme.

  Type: makeThemeAttrs :: AttrSet -> AttrSet
  */
  makeThemeAttrs = args: withHexPrefixes (import ./__makeThemeAttrs.nix args);

  /*
  Generate a kitty configuration string from an attrset.

  Type: makeConf :: AttrSet -> string
  @partial
  */
  makeConf = toKeyValue {
    listsAsDuplicateKeys = true;
    mkKeyValue = k: v: let
      v' =
        if l.isBool v
        then boolToYesNo v
        else v;
    in
      mkKeyValueDefault {} " " k v';
  };
}
