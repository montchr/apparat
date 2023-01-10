# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
args: rec {
  host = import ./_host.nix (args // {inherit net user;});
  net = import ./_net.nix args;
  user = import ./_user.nix args;
}
