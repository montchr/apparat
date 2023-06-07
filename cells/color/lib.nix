# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.strings.lib) maybeApplyPrefix;
  l = inputs.nixpkgs.lib // builtins;

  aliases = import ./lib/aliases.nix;
  base16 = import ./lib/base16.nix;
in {
  inherit aliases base16;

  /*
  Prefix each value in an attrset of strings with a hashmark character to
  represent a set of color values.

  TODO: validate against regex

  Type: withHexPrefixes :: { $[name} :: String } -> { $[name} :: String }

  @partial
  */
  withHexPrefixes = l.mapAttrs (_: maybeApplyPrefix "#");

  /*
  Given a color scheme polarity (light|dark), return the opposite polarity.

  Type: reversePolarity :: SchemePolarity -> SchemePolarity

  ## Examples

  ```
  reversePolarity "light"
  => "dark"
  ```
  */
  reversePolarity = type:
    if ("dark" == type)
    then "light"
    else if ("light" == type)
    then "dark"
    else throw "Unsupported color scheme type '${type}' specified.";
}
