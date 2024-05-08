# SPDX-FileCopyrightText: 2023 Temple University <kleinweb@temple.edu>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
inputs.haumea.lib.load {
  src = ./devshellProfiles;
  inputs = {
    inherit inputs cell;
  };
}
