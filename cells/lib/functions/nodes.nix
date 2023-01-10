# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: {
  uri = import ./nodes/uri.nix {inherit l;};
  normalize-ip6-addr = import ./nodes/normalize-ip6-addr.nix {inherit l;};
}
