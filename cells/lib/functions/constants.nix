# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{l, ...}: {
  /*
  hexchars :: string[]

  List of characters allowed in a hex string.
  */
  hexchars = l.stringToCharacters "0123456789abcdef";
}
