# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{l, ...}: {
  uint = l.mkOptionType {
    name = "unsigned integer";
    check = x: l.isInt x && x >= 0;
    merge = l.mergeOneOption;
  };
}
