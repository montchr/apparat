# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: {
  user = import ./modules/user.nix {inherit inputs cell;};
}
