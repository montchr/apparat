# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: let
  # <https://learn.microsoft.com/en-us/typography/opentype/spec/os2#usweightclass>
  otfWeights = {
    thin = 100;
    extralight = 200;
    light = 300;
    normal = 400;
    medium = 500;
    semibold = 600;
    bold = 700;
    extrabold = 800;
    black = 900;
  };

  aliases = {
    ultralight = otfWeights.extralight;
    regular = otfWeights.normal;
    demibold = otfWeights.semibold;
    ultrabold = otfWeights.extrabold;
    heavy = otfWeights.black;
  };

  fontWeights = otfWeights // aliases;
in rec {
  inherit fontWeights;

  /*
  fontWeightName _numericWeight_
  :: int -> string

  Given a numeric font weight value,
  get the corresponding OpenType weight class name.
  */
  fontWeightName = value: l.findFirst (_n: v: v == value) otfWeights;
}
