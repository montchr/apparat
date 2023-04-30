# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
  treesWithValue = import ./lib/treesWithValue.nix {inherit l;};

  /*
  Like `treesWithValue`, but with a pre-supplied no-op predicate to test a
  boolean value only.

  Type: treesWithEnabledLeaf :: [String] -> AttrSet -> [String]

  Example:
    let
      users = {
        foo = { programs.emacs.enable = true; };
        bar = { programs.emacs.enable = false; };
      };
    in
    lib.treesWithEnabledLeaf ["programs" "emacs" "enable"] users
      => [ "foo" ]
  */
  treesWithEnabledLeaf = treesWithValue (_: v: v);
in {
  inherit treesWithEnabledLeaf treesWithValue;

  flattenAttrs = attrs: l.foldl' (x: y: x // y) {} (l.attrValues attrs);

  /*
  Convert a list of strings to an attrset where the keys match the values.

  Example:
    enumAttrs ["foo" "bar"]
    => {foo = "foo"; bar = "bar";}
  */
  enumAttrs = enum: l.genAttrs enum (s: s);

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
  hasEnabledLeaf = path: attrs: let
    trees = treesWithEnabledLeaf (path ++ ["enable"]) attrs;
  in ((l.length trees) >= 1);
}
