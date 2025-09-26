# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ lib, super, ... }:
let
  inherit (super.constants) hexPattern;

  rgbChannelHexPattern = "${hexPattern}{2}";
  rgbHexPattern = "${hexPattern}{6}";
  rgbaHexPattern = "${hexPattern}{8}";
in
{
  colorHexType = lib.mkOptionType {
    name = "color-hex";
    descriptionClass = "noun";
    description = "RGB color in hex format with optional alpha channel";
    check =
      x:
      !(lib.hasPrefix "#" x)
      && (((lib.match rgbHexPattern x) == [ ]) || ((lib.match rgbaHexPattern x) == [ ]));
  };

  rgbChannelInt = l.types.ints.u8;
  rgbChannelHex = l.types.strMatching rgbChannelHexPattern;
  rgbHex = l.types.strMatching rgbHexPattern;
  rgbaHex = l.types.strMatching rgbaHexPattern;
}
