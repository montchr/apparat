# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) haumea;
  inherit (cell) types;
  l = inputs.nixpkgs.lib // builtins;
in
  (haumea.lib.load {
    src = ./functions;
    inputs = {inherit l inputs;};
    transformer = haumea.lib.transformers.liftDefault;
  })
  // {inherit types;}
