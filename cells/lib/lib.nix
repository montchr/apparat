# SPDX-FileCopyrightText: 2022 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
cellArgs @ {
  inputs,
  cell,
}: let
  inherit (cell) types;
  l = inputs.nixpkgs.lib // builtins;
  fn = path: import path (cellArgs // {inherit l;});
  lib = {
    attrs = fn ./functions/attrs.nix;
    bool = fn ./functions/bool.nix;
    color = fn ./functions/color.nix;
    fonts = fn ./functions/fonts.nix;
    ids = fn ./functions/ids.nix;
    modules = fn ./functions/modules.nix;
    nodes = fn ./functions/nodes.nix;
    nums = fn ./functions/nums.nix;
    opts = fn ./functions/opts.nix;
    str = fn ./functions/str.nix;
    sys = fn ./functions/sys.nix;
  };
in
  ((l.foldr (a: b: a // b) {} (l.attrValues lib)) // lib)
  // {
    # Provide `types` within the main functions file to preserve the expected
    # delineation in the flake's `lib` output. `types` should not be available at
    # the top-level, unlike the other categories of functions above.
    inherit types;
  }
