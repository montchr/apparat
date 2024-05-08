# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs) nixpkgs std;
  inherit (inputs.cells) apparat devshell presets;
  inherit (devshell.lib) pkg pkg';

  l = inputs.nixpkgs.lib // builtins;

  # FIXME: not yet working
  # categorised' = categorised apparat.devshellCategories;
  # general = categorised'.general.pkg;
  # maintenance' = categorised'.maintenance.pkg';

  cats = apparat.devshellCategories;
in
l.mapAttrs (_: std.lib.dev.mkShell) {
  default =
    { ... }:
    {
      name = "apparat";
      imports = [
        presets.devshellProfiles.common
        presets.devshellProfiles.github
        presets.devshellProfiles.licensing
        ##: upstream
        std.std.devshellProfiles.default
      ];
      nixago = [
        (presets.cfg.commitlint { })
        (presets.cfg.lefthook { })
      ];
      packages = [ ];
      commands = [
        (pkg cats.general nixpkgs.just)
        (pkg' "inspect-lock" cats.maintenance nixpkgs.nix-melt)
        # (general nixpkgs.just)
        # (maintenance' "inspect-lock" nixpkgs.nix-melt)
      ];
    };
}
