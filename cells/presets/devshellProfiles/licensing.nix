# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) nixpkgs;
in
  _: {
    packages = [
      nixpkgs.reuse # <https://github.com/fsfe/reuse-tool>
    ];
  }
