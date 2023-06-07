# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.strings.lib) maybeApplyPrefix;
  inherit (cell.constants) hexToDecMap;
  l = inputs.nixpkgs.lib // builtins;

  aliases = import ./lib/aliases.nix;

  /*
  Type: Int -> String
  */
  toHex2 = let
    hex = ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "a" "b" "c" "d" "e" "f"];
    hexVal = l.elemAt hex;
  in
    n: hexVal (l.mod 16 n) + hexVal (l.mod 16 (l.div n 16));
in {
  inherit aliases derivePolarity' toHex2;

  /*
  Guesstimate light/dark polarity for a base16 color scheme.
  Like `derivePolarity'` but

  Type: derivePolarity :: RgbDecTriplet -> SchemePolarity
  */
  derivePolarity = dec: derivePolarity' {inherit dec;};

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
  reversePolarity = type:
    if ("dark" == type)
    then "light"
    else if ("light" == type)
    then "dark"
    else throw "Unsupported color scheme type '${type}' specified.";
}
