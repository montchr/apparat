# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) nixpkgs std;
  inherit (inputs.cells) apparat devshell presets;
  inherit (devshell.lib) cmd cmd';

  l = inputs.nixpkgs.lib // builtins;
  cats = apparat.devshellCategories;
in
  l.mapAttrs (_: std.lib.dev.mkShell) {
    default = {...}: {
      name = "apparat";
      imports = [
        presets.devshellProfiles.common
        presets.devshellProfiles.github
        presets.devshellProfiles.licensing
        ##: upstream
        std.std.devshellProfiles.default
      ];
      nixago = [
        (presets.cfg.commitlint {})
        (presets.cfg.lefthook {})
      ];
      packages = [];
      commands = [
        (cmd nixpkgs.just cats.general)
        (cmd' "inspect-lock" nixpkgs.nix-melt cats.maintenance)
      ];
    };
  }
