# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  super,
  root,
  ...
}:
let
  inherit (root.strings) maybeApplyPrefix;
  inherit (super.constants) hexToDecMap;
in
{
  inherit (super) hex2;

  /*
    Calculate the integer sum of a hexadecimal string.

    Type: String -> Int
  */
  fromHex = v: l.foldl' (acc: x: acc * 16 + hexToDecMap.${x}) 0 (l.stringToCharacters v);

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
  reversePolarity =
    type:
    if ("dark" == type) then
      "light"
    else if ("light" == type) then
      "dark"
    else
      throw "Unsupported color scheme type '${type}' specified.";
}
