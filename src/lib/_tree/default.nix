# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (C) 2019-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later AND MIT
{ inputs, cell }:
let
  inherit (inputs) haumea;
  l = inputs.nixpkgs.lib // builtins;

  hasEnabledLeaf = import ./lib/hasEnabledLeaf.nix { inherit l treesWithEnabledLeaf; };

  flatten = import ./lib/flatten.nix;

  treesWithValue = import ./lib/treesWithValue.nix { inherit l; };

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
    flatten
    hasEnabledLeaf
    treesWithEnabledLeaf
    treesWithValue
    ;

  # Like the non-prime `flatten`, but specifying a slash as separator.
  flatten' = flatten "/";

  rake =
    src:
    (haumea.lib.load {
      inherit src;
      loader = haumea.lib.loaders.path;
    });

  rakeImport =
    src:
    (haumea.lib.load {
      inherit src;
      loader = haumea.lib.loaders.verbatim;
    });
}
