# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells) presets;
  inherit (inputs) nixpkgs;
  l = inputs.nixpkgs.lib // builtins;
in
  _: {
    nixago = [
      (presets.cfg.editorconfig {})
      (presets.cfg.prettier {})
      (presets.cfg.treefmt {})
      (presets.cfg.statix {})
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
        category = "formatters";
        command = ''
          ${nixpkgs.treefmt}/bin/treefmt --no-cache -- $@
        '';
      }
    ];
    devshell.startup.prettier-plugin-toml = l.stringsWithDeps.noDepEntry ''
      export NODE_PATH=${nixpkgs.nodePackages.prettier-plugin-toml}/lib/node_modules:$NODE_PATH
    '';
  }
