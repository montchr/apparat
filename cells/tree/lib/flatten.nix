# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
/*
Synopsis: flatten _tree_

Example input:
```
{
a = {
b = {
c = <path>;
};
};
}
```

Example output:
```
{
"a/b/c" = <path>;
}
```
*
*/
{sep ? "/"}: tree: let
  op = sum: path: val: let
    pathStr = builtins.concatStringsSep sep path;
  in
    if builtins.isPath val
    then
      # builtins.trace "${toString val} is a path"
      (sum
        // {
          "${pathStr}" = val;
        })
    else if builtins.isAttrs val
    then
      # builtins.trace "${builtins.toJSON val} is an attrset"
      # recurse into that attribute set
      (recurse sum path val)
    else
      # ignore that value
      # builtins.trace "${toString path} is something else"
      sum;

  recurse = sum: path: val:
    builtins.foldl'
    (sum: key: op sum (path ++ [key]) val.${key})
    sum
    (builtins.attrNames val);
in
  recurse {} [] tree
