# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  description = "apparat";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.flake-parts.url = "github:hercules-ci/flake-parts";
  inputs.std.url = "github:divnix/std";
  inputs.std.inputs.nixpkgs.follows = "nixpkgs";
  inputs.dmerge.url = "github:divnix/dmerge";
  inputs.haumea.url = "github:nix-community/haumea";
  inputs.haumea.inputs.nixpkgs.follows = "nixpkgs";

  inputs.blank.url = "github:divnix/blank";

  ##: Placeholder Inputs
  inputs = {
    nix-colors.follows = "blank";
  };

  outputs = {
    flake-parts,
    std,
    dmerge,
    ...
  } @ inputs: let
    inherit (std) blockTypes;
    inherit (dmerge) merge chainable chainMerge;
    l = inputs.nixpkgs.lib // builtins;
  in
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux"];
      std.grow.cellsFrom = ./cells;
      std.grow.cellBlocks = with blockTypes; [
        (nixago "cfg")
        (data "data")
        (devshells "devshells")
        (data "devshellCategories")
        (functions "devshellProfiles")
        (functions "functions")
        (functions "lib")
        (functions "modules")
        (installables "packages")
        (functions "types")
      ];
      std.harvest = {
        devShells = [["_automation" "devshells"]];
        # packages = [];
      };
      flake.lib =
        merge
        (std.pick inputs.self [
          ["apparat" "lib"]
          ["apps" "lib"]
          ["lib" "functions"]
        ]) {
          # Retain cell name in output.
          types =
            l.foldl' (x: y: x // y) {}
            (l.map (v: {"${l.head v}" = std.pick inputs.self v;}) [
              ["filesystem" "types"]
              ["lib" "types"]
              ["networking" "types"]
              ["secrets" "types"]
              ["users" "types"]
            ]);
        };
      flake.templates.default = {
        path = ./.;
        description = "apparat";
      };
      imports = [inputs.std.flakeModule];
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
