# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  genId = import ./lib/genId.nix { inherit inputs cell; };
in
{
  inherit genId;

  /*
    genId31 :: string -> uint31

    Generate an 31-bit unsigned integer from a string.

    TODO: Provide explanation, especially for the "magic" number.
    TODO: Example use case.
  */
  genId31 = x: ((cell.genId32 x) + 16777216) / 2;

  /*
    genId32 :: string -> uint32

    Generate a 32-bit unsigned integer from a string.

    Alias for `genId`.
  */
  genId32 = genId;

  /*
    Type: mod :: int -> int

    Source: <https://git.thalheim.io/Mic92/stockholm/src/commit/0b2952f4ed9572521f7c4a21904943ac33c602b0/lib/default.nix#L40>
  */
  mod = x: y: x - y * (x / y);

  /*
    Convert an integer to a floating-point number.

    Type: toFloat :: number -> float

    FIXME: move this to `strings`, rename, and inherit here
  */
  toFloat = x: x + 0.0;
}
