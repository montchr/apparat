# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) haumea;
  l = inputs.nixpkgs.lib // builtins;
in
  haumea.lib.load {
    src = ./lib;
    inputs = {inherit inputs cell l;};
    transformer = haumea.lib.transformers.liftDefault;
  }
