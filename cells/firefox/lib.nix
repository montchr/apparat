# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
  paths = import ./lib/paths.nix;
in {
  inherit paths;

  toUserPrefLine = k: v: "user_pref(\"${k}\", ${l.toJSON v});\n";

  evalSettings = {
    modules,
    theme,
    hmConfig ? null,
    osConfig ? null,
  }:
    l.evalModules {
      modules =
        modules
        ++ (l.singleton {
          _module.args = {inherit hmConfig osConfig theme;};
          _module.freeformType = with l.types;
            lazyAttrsOf (oneOf [bool int str]);
        });
    };
}
