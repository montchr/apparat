# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
# Source: <https://git.thalheim.io/Mic92/stockholm/src/commit/0b2952f4ed9572521f7c4a21904943ac33c602b0/lib/genid.nix>
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.strings.lib) hexchars;
  inherit (cell.lib) mod;
  l = inputs.nixpkgs.lib // builtins;

  /*
  genId :: str -> uint32

  Generate a numeric ID from an input string, where the result is larger than
  the UID of `nobody` and the GID of `nogroup`.

  ## References

  See <nixos/modules/misc/ids.nix> and some spare for stuff like lxd.

  ## Context

  id = genId s = (hash s + min) % max min <= genId s < max

  min = 2^24 =   16777216 = 0x001000000 max = 2^32 = 4294967296 = 0x100000000

  */
  genId = s: sum16 (addmod16_16777216 (hash s));

  /*
  Type: hash :: str -> list8 uint4
  */
  hash = s:
    l.map hexint (l.stringToCharacters (l.substring 32 8 (l.hashString "sha1" s)));

  /*
  Type: sum16 :: list uint -> uint
  */
  sum16 = l.foldl (a: i: a * 16 + i) 0;

  /*
  Type: addmod16_16777216 :: list8 uint4 -> list1 uint8 ++ list6 uint4
  */
  addmod16_16777216 = x: let
    a = 16 * l.head x + l.head (l.tail x);
    d = l.tail (l.tail x);
  in
    [(mod (a + 1) 256)] ++ d;

  /*
  Type: hexint :: char -> uint4
  */
  hexint = x: hexvals.${l.toLower x};

  /*
  Type: hexvals :: attrset char uint4
  */
  hexvals = l.listToAttrs (l.imap (i: c: {
      name = c;
      value = i - 1;
    })
    hexchars);
in
  genId
