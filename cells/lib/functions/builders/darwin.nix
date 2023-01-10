# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  withSystem,
  peers,
  ...
}: let
  inherit (inputs.digga.lib) flattenTree;
  l = inputs.nixpkgs.lib // builtins;
  defaultModules = [
    # sharedProfiles.core
    # homeManagerSettings
    # darwinProfiles.core
    inputs.home-manager.darwinModules.home-manager
    inputs.agenix.nixosModules.age
    # inputs.sops-nix.darwinModules.sops
  ];
in {
  makeDarwinSystem = hostName: darwinArgs @ {system, ...}:
    withSystem system (
      ctx @ {
        inputs',
        packages,
        pkgs,
        ...
      }:
        l.makeOverridable inputs.darwin.lib.darwinSystem {
          inherit system;
          pkgs = darwinArgs.pkgs or pkgs;
          modules =
            defaultModules
            ++ (l.attrValues sharedModules)
            ++ (l.attrValues (flattenTree darwinModules))
            ++ (darwinArgs.modules or [])
            ++ roles.workstation
            ++ [
              {
                _module.args = {
                  inherit inputs' peers primaryUser;
                  inherit (ctx.config) packages;
                  isNixos = false;
                };
                networking.hostName = hostName;
                networking.computerName = hostName;
                home-manager.sharedModules = [{_module.args.isNixos = false;}];
              }
              darwinMachines.${hostName}
            ];
          specialArgs = {
            inherit
              self
              inputs
              darwinProfiles
              packages
              roles
              sharedProfiles
              system
              ;
            inherit (pkgs.stdenv.hostPlatform) isDarwin isLinux isMacOS;
          };
        }
    );
}
