# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  lib,
  super,
  root,
  ...
}:
let
  inherit (root.strings) maybeApplyPrefix;
  inherit (super.constants) hexToIntMap intToHexMap;

  derivePolarity = rgb: derivePolarity' { inherit rgb; };

  /*
    Guesstimate light/dark polarity for a RGB decimal color value.

    # Type

    ```
    derivePolarity' :: { rgb :: RgbDecTriplet, threshold :: Int ? } -> SchemePolarity
    RgbDecTriplet  :: { r :: Int, g :: Int, b :: Int }
    SchemePolarity :: "dark" | "light"
    ```
  */
  derivePolarity' =
    {
      rgb,
      # TODO: it would be nice to know where this magic number came
      # from.  i know i copied it from somewhere else (ugh, where?!
      # sorry to whomever i stole this from), but that didn't have an
      # explanation either.
      threshold ? 382,
    }:
    let
      inherit (rgb) r g b;
    in
    if r + g + b >= threshold then "light" else "dark";

  hexPairToInt =
    hexPair:
    let
      high = hexDigitToInt (builtins.substring 0 1 hexPair);
      low = hexDigitToInt (builtins.substring 1 1 hexPair);
    in
    high * 16 + low;

  intToHexPair =
    n:
    let
      high = builtins.div n 16; # Integer division
      low = n - (high * 16); # Modulo
    in
    (intToHexDigit high) + (intToHexDigit low);

  # Helper function to convert a single hex digit to decimal
  hexDigitToInt = digit: hexToIntMap.${digit} or (throw "Invalid hex digit: ${digit}");

  # Helper function to convert decimal to hex digit
  intToHexDigit = n: intToHexMap.${toString n} or (throw "Invalid hex value: ${toString n}");

in
{
  inherit
    derivePolarity
    derivePolarity'
    hexDigitToInt
    intToHexDigit
    ;

  /*
    Prefix each value in an attrset of strings with a hashmark character to
    represent a set of color values.

    TODO: validate against regex

    Type: withHexPrefixes :: { $[name} :: String } -> { $[name} :: String }

    @partial
  */
  withHexPrefixes = lib.mapAttrs (_: maybeApplyPrefix "#");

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

  /**
    Convert hex string to RGB(A) attribute set

    # Inputs

    `hex`

    : Hexadecimal color string (6 or 8 chars), with or without # prefix

    # Type

    ```
    hexToRgb :: String -> { r :: Int, g :: Int, b :: Int } | { r :: Int, g :: Int, b :: Int, a :: Int }
    ```

    # Example

    ```nix
    hexToRgb "#ff0000"
    => { r = 255; g = 0; b = 0; }

    hexToRgb "00ff0080"
    => { r = 0; g = 255; b = 0; a = 128; }
    ```
  */
  hexToRgb =
    hex:
    let
      cleanHex = lib.removePrefix "#" hex;
      hexLen = builtins.stringLength cleanHex;
      validHex =
        if hexLen != 6 && hexLen != 8 then
          throw "Hex color must be 6 or 8 characters (got ${toString hexLen}): ${hex}"
        else
          cleanHex;
      rgb = {
        r = hexPairToInt (builtins.substring 0 2 validHex);
        g = hexPairToInt (builtins.substring 2 2 validHex);
        b = hexPairToInt (builtins.substring 4 2 validHex);
      };
      withAlpha = rgb: rgb // { a = (hexPairToInt (builtins.substring 6 2 validHex)) / 255.0; };
    in
    if hexLen == 8 then withAlpha rgb else rgb;

  /**
    Convert RGB(A) attribute set to hex string

    # Inputs

    `rgb`
    : Attribute set with rgb values (0-255), and optional alpha float

    # Type

    ```
    rgbToHex :: { r :: Int, g :: Int, b :: Int, a :: Float ? } -> String
    ```

    # Example

    ```nix
    rgbToHex { r = 255; g = 0; b = 0; }
    => "#ff0000"

    rgbToHex { r = 0; g = 255; b = 0; a = 0.5; }
    => "#00ff0080"
    ```
  */
  rgbToHex =
    rgb:
    let
      hasAlpha = rgb ? a;

      validateComponent =
        name: value:
        if value < 0 || value > 255 then
          throw "RGB component ${name} must be 0-255 (got ${toString value})"
        else
          value;

      validateAlphaComponent =
        name: value:
        if value < 0.0 || value > 1.0 then
          throw "Alpha component ${name} must be 0.0-1.0 (got ${toString value})"
        else
          value;

      r = validateComponent "r" rgb.r;
      g = validateComponent "g" rgb.g;
      b = validateComponent "b" rgb.b;
      a =
        if hasAlpha then
          let
            rounded = builtins.floor ((validateAlphaComponent "a" rgb.a) * 255.0 + 0.5);
            # HACK: builtins.floor returns a float (e.g. 153.0), but we
            # need an integer (153).  JSON round-trip is the cleanest
            # option.  BUT, BEWARE:
            # https://github.com/NixOS/nix/issues/5733  Basically,
            # floats in Nix are very broken.
            alphaInt = builtins.fromJSON (builtins.toJSON rounded);
          in
          alphaInt
        else
          null;

      baseHex = "${intToHexPair r}${intToHexPair g}${intToHexPair b}";
    in
    "#${if hasAlpha then "${baseHex}${intToHexPair a}" else baseHex}";
}
