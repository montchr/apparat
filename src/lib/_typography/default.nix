# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (cell.constants) otfWeights;
  l = inputs.nixpkgs.lib // builtins;
in
{
  /*
    fontWeightName _numericWeight_
    :: int -> string

    Given a numeric font weight value,
    get the corresponding OpenType weight class name.
  */
  fontWeightName = value: l.findFirst (_n: v: v == value) otfWeights;
}
