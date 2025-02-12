# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, lib, ... }:
let
  lib' = inputs.haumea.lib.load {
    src = ./.;
    inputs = [ lib ];
    transformer = inputs.haumea.lib.transformers.liftDefault;
  };
in
{
  inherit (lib')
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

  inherit (lib'.attrsets) enumAttrs lift;

  inherit (lib'.booleans) boolToOnOffString boolToYesNoString tern;

  inherit (lib'.networking) getFqdn normalize-ip6-addr uri;

  inherit (lib'.nums)
    genId
    genId31
    genId32
    mod
    toFloat
    ;

  inherit (lib'.options)
    mkDisableOption
    mkOpt
    mkOpt'
    mkBoolOpt
    ;

  inherit (lib'.tree)
    hasEnabledLeaf
    rake
    treesWithEnabledLeaf
    treesWithValue
    ;
  flattenTree = lib'.tree.flatten';
  flattenTreeSep = lib'.tree.flatten;

  inherit (lib'.typography) fontWeightName;

  inherit (lib'.users) homePrefix;

  inherit (lib'.strings)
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
