# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) nixpkgs std;
  inherit (inputs.cells) presets;
  l = inputs.nixpkgs.lib // builtins;
  name = "apparat";
  cats = cell.devshellCategories;
in
  l.mapAttrs (_: std.lib.dev.mkShell) {
    default = {...}: {
      inherit name;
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
        {
          package = nixpkgs.reuse;
          category = cats.legal;
        }
        {
          package = nixpkgs.just;
          category = cats.general;
        }
      ];
    };
  }
