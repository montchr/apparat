# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ l, super, ... }:
let
  inherit (super) treesWithEnabledLeaf;
in
/*
  hasEnabledLeaf :: [String] -> AttrSet -> Bool

  Whether any of the top-level trees of the same structure have a module-like
  "enable" option whose value is true.

  Example:

  ```nix
  {config,...}:
  let
    hmUsers = config.home-manager.users;
    hasUserEmacs = hasEnabledLeaf ["programs" "emacs"] hmUsers;
  in
  {
    home-manager.users = {
      foo = { programs.emacs.enable = true; };
      bar = { programs.neovim.enable = true; };
    };
    programs.emacs.enable = hasUserEmacs;
  }
  ```
*/
path: attrs:
let
  trees = treesWithEnabledLeaf (path ++ [ "enable" ]) attrs;
in
((l.length trees) >= 1)
