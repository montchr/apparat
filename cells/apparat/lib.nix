# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) cells;

  # TODO: this hurts...
  attrsets = cells.attrsets.lib;
  booleans = cells.booleans.lib;
  color = cells.color.lib;
  firefox = cells.firefox.lib;
  fzf = cells.fzf.lib;
  kitty = cells.kitty.lib;
  networking = cells.networking.lib;
  nums = cells.nums.lib;
  strings = cells.strings.lib;
  typography = cells.typography.lib;
  yabai = cells.yabai.lib;
  yt-dl = cells.yt-dl.lib;

  out = {
    inherit
      attrsets
      booleans
      color
      firefox
      fzf
      kitty
      networking
      nums
      strings
      typography
      yabai
      yt-dl
      ;

    inherit
      (attrsets)
      enumAttrs
      hasEnabledLeaf
      treesWithEnabledLeaf
      treesWithValue
      flattenAttrs
      ;

    inherit
      (booleans)
      boolToOnOffString
      boolToYesNoString
      tern
      ;

    inherit
      (networking)
      normalize-ip6-addr
      uri
      ;

    inherit
      (nums)
      mod
      toFloat
      ;

    inherit
      (typography)
      fontWeights
      fontWeightName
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
in
  cells.lib.functions // out
