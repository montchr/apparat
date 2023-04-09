# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
#
## Source:
# - <https://git.thalheim.io/Mic92/stockholm/src/commit/0b2952f4ed9572521f7c4a21904943ac33c602b0/lib>
{
  self,
  super,
  ...
}: {
  /*
  genid_uint31
  :: string -> uint31

  Generate an 31-bit unsigned integer from a string.

  TODO: Provide explanation, especially for the "magic" number.
  TODO: Example use case.
  */
  genid_uint31 = x: ((self.genid_uint32 x) + 16777216) / 2;

  /*
  genid_uint32
  :: string -> uint32

  Generate a 32-bit unsigned integer from a string.

  Alias for `genid`.
  */
  genid_uint32 = super.genid;
}
