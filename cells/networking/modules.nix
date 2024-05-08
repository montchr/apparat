# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
inputs.haumea.lib.load {
  src = ./modules;
  inputs = {
    inherit inputs cell;
  };
}
