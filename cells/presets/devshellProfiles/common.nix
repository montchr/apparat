# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells) apparat;
  inherit (inputs) nixpkgs;
  inherit (cell) cfg;
  l = inputs.nixpkgs.lib // builtins;
  cats = apparat.devshellCategories;
in
  _: {
    nixago = [
      (cfg.editorconfig {})
      (cfg.prettier {})
      (cfg.treefmt {})
      (cfg.statix {})
    ];
    packages = [
      nixpkgs.deadnix
      nixpkgs.fd
      nixpkgs.ripgrep
    ];
    commands = [
      {
        name = "fmt";
        help = "apply formatting fixes to files (default: all project files)";
        category = cats.maintenance;
        command = ''
          ${nixpkgs.treefmt}/bin/treefmt --no-cache -- $@
        '';
      }
    ];
    devshell.startup.prettier-plugin-toml = l.stringsWithDeps.noDepEntry ''
      export NODE_PATH=${nixpkgs.nodePackages.prettier-plugin-toml}/lib/node_modules:$NODE_PATH
    '';
  }
