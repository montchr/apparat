# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.attrsets.lib) enumAttrs;
in
  (enumAttrs [
    "legal"
    "maintenance"
  ])
  // {
    # FIXME: default upstream category compat
    #        "general" by itself results in juxtapositional redundancy
    general = "general commands";
  }
