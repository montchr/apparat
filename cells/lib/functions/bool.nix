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
  iif = p: t: f:
    if p
    then t
    else f;
}
