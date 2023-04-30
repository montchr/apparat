# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{lib}: let
  inherit (builtins) isString;
  inherit (lib) concatMapStringsSep;

  /*
  @partial
  */
  range = concatMapStringsSep "-" prefix;

  fromVal = x:
    if (isString x)
    then (prefix x)
    else (range x);

  prefix = x: "U+" + x;
in rec {
  inherit fromVal prefix range;

  /*
  @partial
  */
  string = concatMapStringsSep "," fromVal;
}
