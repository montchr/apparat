# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs.cells.tree.lib) flatten flatten';
  l = inputs.nixpkgs.lib // builtins;
in
{
  inherit flatten flatten';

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
  lift = attrs: l.foldl' (x: y: x // y) { } (l.attrValues attrs);

  /*
    Convert a list of strings to an attrset where the keys match the values.

    Type: [ word :: String ] => { ${word} :: word }

    Example: enumAttrs ["foo" "bar"] => {foo = "foo"; bar = "bar";}
  */
  enumAttrs = enum: l.genAttrs enum (s: s);
}
