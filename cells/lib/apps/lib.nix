# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
cellArgs @ {
  inputs,
  cell,
}: let
  inherit (cell.modules) importLeaves;
in
  importLeaves ./lib cellArgs
