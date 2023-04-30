# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later

{
  inputs,
  cell,
}: let
  inherit (inputs) cells;
  # inherit (inputs.cells) datatypes filesystem firefox fzf
  # l = inputs.nixpkgs.lib // builtins;
  inherit (cells.datatypes.lib) attrs booleans nums strings;

  color = cells.color.lib;
  networking = cells.networking.lib;

  datatypes = {
    inherit attrs booleans nums strings;
    inherit
      (attrs)
      enumAttrs
      flattenAttrs
      hasEnabledLeaf
      treesWithEnabledLeaf
      ;
    inherit
      (booleans)
      tern
      boolToOnOffString
      boolToYesNoString
      ;
    inherit
      (nums)
      mod
      toFloat
      ;
    inherit
      (strings)
      lowerFirstChar
      maybeApplyPrefix
      test
      testString
      transformFirstChar
      trim
      upperFirstChar
      ;
  };

  firefox = cells.firefox.lib;
  fzf = cells.fzf.lib;
  kitty = cells.kitty.lib;
in
  datatypes
  // cells.lib.functions
  // {
    inherit color firefox fzf kitty networking;
    inherit (networking) normalize-ip6-addr uri;
  }
