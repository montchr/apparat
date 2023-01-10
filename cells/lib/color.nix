# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (cell.strings) maybeApplyPrefix;
  inherit (inputs.std.cells.errors) requireInput;
  inherit (nix-colors) colorSchemes;
  nix-colors = requireInput "nix-colors" "github:Misterio77/nix-colors" "flib.lib.color";

  l = inputs.nixpkgs.lib // builtins;
in rec {
  /*
  getColorScheme _schemeName_
  :: string -> AttrSet

  Get a library color scheme specification by name.
  */
  getColorScheme = name: colorSchemes.${name};

  /*
  getColorScheme' _schemeName_
  :: string -> AttrSet

  Get the set of prefixed hex color values for the named library color scheme.
  */
  getColorScheme' = name: asHexColors (getColorScheme name).colors;

  /*
  asHexColors _attrs_
  :: (string, string) -> (string, string)
  @partial

  Prefix each value in an attrset of strings with a hashmark to represent a set
  of color values.
  */
  asHexColors = l.mapAttrs (_: maybeApplyPrefix "#");

  /*
  semanticAliases _colorSchemeValues_
  :: AttrSet -> AttrSet
  @partial

  Mapping of common semantic usages to Base16 color values.
  */
  semanticAliases = import ./color/semanticAliases.nix;

  inverseSchemeType = type:
    if ("dark" == type)
    then "light"
    else if ("light" == type)
    then "dark"
    else throw "Unsupported color scheme type '${type}' specified.";
}
