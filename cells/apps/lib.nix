# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs) haumea;
  l = inputs.nixpkgs.lib // builtins;
in {
  # FIXME: awkward `apps.lib.apps` necessary to get `self.lib.apps` flake output
  apps = haumea.lib.load {
    src = ./lib;
    inputs = {inherit l inputs;};
    transformer = haumea.lib.transformers.liftDefault;
  };
}
