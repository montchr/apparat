# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  description = "apparat";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    devshell.url = "github:numtide/devshell";
    haumea = {
      url = "github:nix-community/haumea";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-unit = {
      url = "github:nix-community/nix-unit";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };
    globset = {
      url = "github:pdtpartners/globset";
      inputs.nixpkgs-lib.follows = "nixpkgs-lib";
    };
    nixpkgs-lib.follows = "flake-parts/nixpkgs-lib";
  };

  outputs =
    { flake-parts, nixpkgs, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      imports = [
        inputs.devshell.flakeModule

        ./devshells.nix
        ./tests
      ];

      flake.lib = inputs.haumea.lib.load {
        src = ./src/lib;
        inputs = {
          inherit (nixpkgs) lib;
          l = nixpkgs.lib // builtins;
        };
        transformer = inputs.haumea.lib.transformers.liftDefault;
      };

    };

  # std.growOn {
  #   inherit inputs;
  #   cellsFrom = ./cells;
  #   cellBlocks = with std.blockTypes; [
  #     (data "constants")
  #     (data "data")
  #     (data "devshellCategories")
  #     (devshells "devshells")
  #     (functions "devshellProfiles")
  #     (functions "functions")
  #     (functions "homeModules")
  #     (functions "lib")
  #     (functions "modules")
  #     (functions "types")
  #     (installables "packages")
  #     (nixago "cfg")
  #   ];
  # }
  # {
  #   devShells = std.harvest self [["_automation" "devshells"]];
  #   homeManagerModules = std.pick self ["apparat" "homeModules"];
  #   constants = std.pick self ["apparat" "constants"];
  #   lib = std.pick self ["apparat" "lib"];
  #   types = std.pick self ["apparat" "types"];
  # };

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
