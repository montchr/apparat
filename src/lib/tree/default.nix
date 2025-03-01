# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (C) 2019-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later AND MIT
{ super, ... }:
let
  inherit (super) flatten treesWithValue;

  /*
    Like `treesWithValue`, but with a pre-supplied no-op predicate to test a
    boolean value only.

    Type: [String] -> { ${name} :: T } -> [String]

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
in
{
  inherit
    treesWithEnabledLeaf
    ;

  # Like the non-prime `flatten`, but specifying a slash as separator.
  flatten' = flatten "/";
}
