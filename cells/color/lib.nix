# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.datatypes.lib.strings) maybeApplyPrefix;
  l = inputs.nixpkgs.lib // builtins;
  aliases = import ./lib/aliases.nix;
in {
  inherit aliases;

  /*
  withHexPrefixes _attrs_
  :: (string, string) -> (string, string)
  @partial

  Prefix each value in an attrset of strings with a hashmark to represent a set
  of color values.
  */
  withHexPrefixes = l.mapAttrs (_: maybeApplyPrefix "#");

  /*
  reversePolarity _schemeType_

  Given a color scheme polarity (light|dark), return the opposite polarity.

  Example:
    reversePolarity "light"
    => "dark"
  */
  reversePolarity = type:
    if ("dark" == type)
    then "light"
    else if ("light" == type)
    then "dark"
    else throw "Unsupported color scheme type '${type}' specified.";
}
