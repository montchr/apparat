# SPDX-FileCopyrightText: Copyright (c) 2022-2023 Chris Montgomery
# SPDX-FileCopyrightText: Copyright (C) 2020-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
#
#: Source: <https://github.com/divnix/digga/blob/bca4b89f497b8553dd9c0006e85c65e3e2937743/src/importers.nix#L2-L59>
{l}:
/*
flattenTree _tree_

Flattens a _tree_ of the shape that is produced by `rakeLeaves`.

## Output Format

An attrset with names in the spirit of the Reverse DNS Notation form
that fully preserve information about grouping from nesting.

## Example

### Input

```
{
  a = {
    b = {
      c = <path>;
    };
  };
}
```

### Output

```
{
  "a.b.c" = <path>;
}
```
*/
tree: let
  op = sum: path: val: let
    pathStr = l.concatStringsSep "." path; # dot-based reverse DNS notation
  in
    if l.isPath val
    then
      # l.trace "${toString val} is a path"
      (sum
        // {
          "${pathStr}" = val;
        })
    else if l.isAttrs val
    then
      # l.trace "${l.toJSON val} is an attrset"
      # recurse into that attribute set
      (recurse sum path val)
    else
      # ignore that value
      # l.trace "${toString path} is something else"
      sum;

  recurse = sum: path: val:
    l.foldl'
    (sum: key: op sum (path ++ [key]) val.${key})
    sum
    (l.attrNames val);
in
  recurse {} [] tree
