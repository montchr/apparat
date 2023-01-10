# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in {
  uri = import ./net/uri.nix {inherit l;};
  normalize-ip6-addr = import ./net/normalize-ip6-addr.nix {inherit l;};
}
