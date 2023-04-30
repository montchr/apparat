# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.datatypes.lib.attrs) enumAttrs;
in
  enumAttrs [
    "general"
    "legal"
    "maintenance"
  ]
