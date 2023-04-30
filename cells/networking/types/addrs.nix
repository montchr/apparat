# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
  ...
}: let
  inherit (inputs.cells.datatypes.lib.strings) test;
  l = inputs.nixpkgs.lib // builtins;
  t = l.types;
in rec {
  ipAddr = t.either ipAddr4 ipAddr6;

  ipAddr4 = l.mkOptionType {
    name = "IPv4 address";
    check = let
      IPv4address = let
        d = "([1-9]?[0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])";
      in
        l.concatMapStringsSep "." (l.const d) (l.range 1 4);
    in
      test IPv4address;
    merge = l.mergeOneOption;
  };

  ipAddr6 = l.mkOptionType {
    name = "IPv6 address";
    check = let
      # TODO(stockholm): check IPv6 address harder
      IPv6address = "[0-9a-f.:]+";
    in
      test IPv6address;
    merge = l.mergeOneOption;
  };

  cidrAddr = t.either cidrAddr4 cidrAddr6;

  cidrAddr4 = l.mkOptionType {
    name = "CIDRv4 address";
    check = let
      CIDRv4address = let
        d = "([1-9]?[0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])";
      in
        l.concatMapStringsSep "." (l.const d) (l.range 1 4) + "(/([1-2]?[0-9]|3[0-2]))?";
    in
      test CIDRv4address;
    merge = l.mergeOneOption;
  };

  cidrAddr6 = l.mkOptionType {
    name = "CIDRv6 address";
    check = let
      # TODO(stockholm): check IPv6 address harder
      CIDRv6address = "[0-9a-f.:]+(/([0-9][0-9]?|1[0-2][0-8]))?";
    in
      test CIDRv6address;
    merge = l.mergeOneOption;
  };
}
