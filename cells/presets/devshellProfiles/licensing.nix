# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) nixpkgs;
  inherit (inputs.cells) apparat devshell;
  inherit (devshell.lib) pkg;
  cats = apparat.devshellCategories;
in
  _: {
    packages = [nixpkgs.reuse];
    commands = [
      (pkg cats.legal nixpkgs.reuse)
    ];
  }
