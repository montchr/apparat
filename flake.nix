# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  description = "apparat";

  ##: core
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.std.url = "github:divnix/std";
  inputs.haumea.url = "github:nix-community/haumea";

  ##: placeholders
  inputs.std.inputs.devshell.url = "github:numtide/devshell";
  inputs.std.inputs.nixago.url = "github:nix-community/nixago";
  inputs.blank.url = "github:divnix/blank";
  inputs.nix-colors.follows = "blank";

  ##: deduped
  inputs.std.inputs.nixpkgs.follows = "nixpkgs";
  inputs.haumea.inputs.nixpkgs.follows = "nixpkgs";

  outputs =
    { std, self, ... }@inputs:
    std.growOn
      {
        inherit inputs;
        cellsFrom = ./cells;
        cellBlocks = with std.blockTypes; [
          (data "constants")
          (data "data")
          (data "devshellCategories")
          (devshells "devshells")
          (functions "devshellProfiles")
          (functions "functions")
          (functions "homeModules")
          (functions "lib")
          (functions "modules")
          (functions "types")
          (installables "packages")
          (nixago "cfg")
        ];
      }
      {
        devShells = std.harvest self [
          [
            "_automation"
            "devshells"
          ]
        ];
        homeManagerModules = std.pick self [
          "apparat"
          "homeModules"
        ];
        constants = std.pick self [
          "apparat"
          "constants"
        ];
        lib = std.pick self [
          "apparat"
          "lib"
        ];
        types = std.pick self [
          "apparat"
          "types"
        ];
      };

  nixConfig = {
    extra-experimental-features = "nix-command flakes";
    extra-substituters = [
      "https://dotfield.cachix.org"
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "dotfield.cachix.org-1:b5H/ucY/9PDARWG9uWA87ZKWUBU+hnfF30amwiXiaNk="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
}
