# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.datatypes.lib.strings) test;
  l = inputs.nixpkgs.lib // builtins;

  # RFC952, B. Lexical grammar, <name>
  # RFC1123, 2.1  Host Names and Numbers
  label = l.mkOptionType {
    name = "label";
    # TODO(stockholm): case-insensitive labels
    check = test "[0-9A-Za-z]([0-9A-Za-z-]*[0-9A-Za-z])?";
    merge = l.mergeOneOption;
  };
in {
  inherit label;

  # RFC952, B. Lexical grammar, <hname>
  hostName = l.mkOptionType {
    name = "hostName";
    check = x: l.isString x && l.all label.check (l.splitString "." x);
    merge = l.mergeOneOption;
  };
}
