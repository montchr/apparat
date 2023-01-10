# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in rec {
  isDarwin = l.hasSuffix "-darwin";
  isLinux = l.hasSuffix "-linux";
  # FIXME:
  # eachDarwinSystem = l.genAttrs (l.filter isDarwin supportedSystems);
  # eachLinuxSystem = l.genAttrs (l.filter isLinux supportedSystems);
}
