# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
_:
/*
  Recursively flatten a tree-like attribute set, where the resulting names
  map to the concatenated path of its value's original location in the tree.

  ## Type

  FIXME: this is probably totally wrong but was a fun thought experiment...
         it would be interesting to verify the correctness of my guess
         (though of course the specification is experimental anyway).
         see: <https://typednix.dev/specification/attrset.html>

  String ->
    tree :: {
      [ name :: String ] :: (
        leaf :: (T | (
          branch :: (leaf | tree)
        ))
      ), ... } ->
      { ${path} :: leaf }

  ## Example

  ```
  flatten "/" {
    a = {
      b = {
        c = <path>;
      };
    };
  }
  => { "a/b/c" = <path>; }
  ```
*/
sep: tree:
let
  inherit (builtins)
    attrNames
    concatStringsSep
    foldl'
    isAttrs
    ;
  op =
    acc: cur: val:
    if isAttrs val then (recurse acc cur val) else (acc // { "${concatStringsSep sep cur}" = val; });
  recurse =
    acc: cur: val:
    foldl' (acc': key: op acc' (cur ++ [ key ]) val.${key}) acc (attrNames val);
in
recurse { } [ ] tree
