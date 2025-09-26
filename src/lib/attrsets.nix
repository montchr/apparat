# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ lib, root, ... }:
let
  inherit (root.misc) isEmpty;
  inherit (root.tree) flatten flatten';

  /**
    Extract the value from the head of an attrset, otherwise return an
    empty attrset.

    This function is designed for attrsets that are known to have
    exactly zero or one attribute.  If the input attrset has one or more
    attribute, return the value of the first attribute's value.  If the
    input attrset is empty, return an empty attrset.

    # Arguments

    `attrset`

    : An attribute set containing exactly zero or one attribute

    # Type

    getSingleValue :: AttrSet -> Any

    # Examples

    ```nix
    getSingleValue { foo = "bar"; }
    => "bar"

    getSingleValue {}
    => null

    getSingleValue { x = { a = 1; b = 2; }; }
    => { a = 1; b = 2; }
    ```
  */
  getSingleValue =
    attrset:
    let
      values = builtins.attrValues attrset;
    in
    if values == [ ] then null else builtins.head values;

  /**
    isPrimary :: Attrset -> Any
  */
  isPrimary = value: value.primary or false;
in
{
  inherit
    flatten
    flatten'
    getSingleValue
    isEmpty
    isPrimary
    ;

  /*
    Merge and lift first-level attributes to the top level,
    discarding the original top-level names.

    ## Type

    { ${name} :: { ${a} :: T, ... }, ... } -> { ${a} :: T // ... }

    ## Examples

    ```
    lift {
      a = { b = "foo"; };
      c.d = { e = "bar"; };
    }
    => {
      b = "foo";
      d = { e = "bar"; };
    }
    ```

    ```
    lift {
      a = { b = "foo"; };
      c.d = "bar";
      e = "oof";
    }
    => error: value is a string while a set was expected
    ```
  */
  lift = attrs: lib.foldl' (x: y: x // y) { } (lib.attrValues attrs);

  /*
    Convert a list of strings to an attrset where the keys match the values.

    Type: [ word :: String ] => { ${word} :: word }

    Example: enumAttrs ["foo" "bar"] => {foo = "foo"; bar = "bar";}
  */
  enumAttrs = enum: lib.genAttrs enum (s: s);

  filterPrimary =
    value:
    if lib.isAttrs value then
      value |> lib.filterAttrs (_: isPrimary) |> getSingleValue
    else if lib.isList value then
      value |> lib.filter isPrimary |> lib.head
    else
      throw "Unsupported type";
}
