# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ l, super, ... }:
let
  inherit (super.constants) hexPattern;

  hexPattern' = count: ''${hexPattern}{${l.toString count}}'';
in
{
  hexColorType = l.mkOptionType {
    name = "hex-color";
    descriptionClass = "noun";
    description = "RGB color in hex format";
    # FIXME: pattern match
    check = x: l.isString x && !(l.hasPrefix "#" x);
  };

  rgbChannelHex = l.types.strMatching (hexPattern' 2);

  rgbChannelDec = l.types.ints.u8;

  rgbHex = l.types.strMatching (hexPattern' 6);

  rgbaHex = l.types.strMatching (hexPattern' 8);
}
