# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{l, ...}: rec {
  prefix = x: "U+" + x;

  /*
  @partial
  */
  range = l.concatMapStringsSep "-" prefix;

  fromVal = x:
    if (l.isString x)
    then (prefix x)
    else (range x);

  /*
  @partial
  */
  string = l.concatMapStringsSep "," fromVal;
}
