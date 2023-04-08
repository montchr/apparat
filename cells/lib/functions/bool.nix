# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: {
  /*
  Inline if-then-else ternary.

  Type: Bool -> Any -> Any

  Example:
    let foo = "bar"; in
    tern (foo == "bar") "fnord" "word"
    => "fnord"
  */
  tern = p: t: f:
    if p
    then t
    else f;

  /*
  Convert a boolean to a "yes" or "no" string.

  Commonly useful in program configuration files.

  Type: boolToOnOffString :: boolean -> string
  */
  boolToOnOffString = value:
    if value
    then "on"
    else "off";

  /*
  Convert a boolean to a "yes" or "no" string.

  Commonly useful in program configuration files.

  Type: boolToYesNoString :: boolean -> string
  */
  boolToYesNoString = value:
    if value
    then "yes"
    else "no";
}
