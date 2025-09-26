# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ root, ... }:
{

  inherit (root.attrsets) enumAttrs lift;

  inherit (root.booleans) boolToOnOffString boolToYesNoString tern;

  inherit (root.misc) isEmpty;

  inherit (root.networking) getFqdn normalize-ip6-addr uri;

  inherit (root.nums)
    genId
    genId31
    genId32
    mod
    toFloat
    ;

  inherit (root.options)
    mkDisableOption
    mkOpt
    mkOpt'
    mkBoolOpt
    ;

  inherit (root.tree)
    hasEnabledLeaf
    rake
    treesWithEnabledLeaf
    treesWithValue
    ;
  flattenTree = root.tree.flatten';
  flattenTreeSep = root.tree.flatten;

  inherit (root.typography) fontWeightName;

  inherit (root.user) homePrefix;

  inherit (root.strings)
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
