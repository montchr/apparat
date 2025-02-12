# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Sources:
# - <https://git.thalheim.io/Mic92/stockholm/src/commit/6cb7fb16a1e4b9a70fc4668dd1c9db19a3ea1c5c/lib/types.nix>
{ inputs, cell }:
let
  l = inputs.nixpkgs.lib // builtins;
  lowerBoundedInt =
    min:
    l.mkOptionType {
      name = "lower bounded integer";
      check = x: l.isInt x && min <= x;
      merge = l.mergeOneOption;
    };
in
{
  inherit lowerBoundedInt;

  uint = l.mkOptionType {
    inherit (lowerBoundedInt 0) check;
    name = "unsigned integer";
    merge = l.mergeOneOption;
  };

  boundedInt =
    min: max:
    l.mkOptionType {
      name = "bounded integer";
      check = x: l.isInt x && min <= x && x <= max;
      merge = l.mergeOneOption;
    };

  positive = l.mkOptionType {
    inherit (lowerBoundedInt 1) check;
    name = "positive integer";
    merge = l.mergeOneOption;
  };
}
