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
  darwin = cells.darwin.lib;
  devshell = cells.devshell.lib;
  firefox = cells.firefox.lib;
  fzf = cells.fzf.lib;
  hm = cells.home-manager.lib;
  kitty = cells.kitty.lib;
  neovim = cells.neovim.lib;
  networking = cells.networking.lib;
  nums = cells.nums.lib;
  options = cells.options.lib;
  strings = cells.strings.lib;
  systems = cells.systems.lib;
  tree = cells.tree.lib;
  typography = cells.typography.lib;
  users = cells.users.lib;
  yabai = cells.yabai.lib;
  yt-dl = cells.yt-dl.lib;
in {
  inherit
    attrsets
    booleans
    color
    darwin
    devshell
    firefox
    fzf
    hm
    kitty
    neovim
    networking
    nums
    options
    strings
    systems
    tree
    typography
    users
    yabai
    yt-dl
    ;

  inherit
    (attrsets)
    enumAttrs
    lift
    ;

  inherit
    (booleans)
    boolToOnOffString
    boolToYesNoString
    tern
    ;

  inherit
    (hm)
    mkHomeConfigs
    ;

  inherit
    (networking)
    getFqdn
    normalize-ip6-addr
    uri
    ;

  inherit
    (nums)
    genId
    genId31
    genId32
    mod
    toFloat
    ;

  inherit
    (options)
    mkDisableOption
    mkOpt
    mkOpt'
    mkBoolOpt
    ;

  inherit
    (tree)
    hasEnabledLeaf
    rake
    treesWithEnabledLeaf
    treesWithValue
    ;
  flattenTree = tree.flatten';
  flattenTreeSep = tree.flatten;

  inherit
    (typography)
    fontWeights
    fontWeightName
    ;

  inherit
    (users)
    homePrefix
    ;

  inherit
    (strings)
    lowerFirstChar
    maybeApplyPrefix
    quote
    test
    testString
    transformFirstChar
    trim
    upperFirstChar
    ;
}
