# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (C) 2019-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
# Source: <https://github.com/divnix/digga/blob/0595ae70cdb5ccf1ab031199fe98551c4b378bd9/src/generators.nix>
{
  l,
  inputs,
  cell,
}: let
  inherit (inputs.cells.networking.lib) getFqdn;
in
  /*
  Extract all Home Manager configurations from a single NixOS or nix-darwin
  system configuration into a new attrset keyed by the format `<username>@<fqdn>`.

  Useful in generating the `homeConfigurations` flake output for
  interoperability with the `home-manager` CLI.
  */
  systemConfiguration:
    l.mapAttrs'
    (user: v: {
      name = "${user}@${getFqdn systemConfiguration}";
      value = v.home;
    })
    systemConfiguration.config.home-manager.users
