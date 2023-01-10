# SPDX-FileCopyrightText: Copyright (C) 2022-2023 Chris Montgomery
# SPDX-FileCopyrightText: Copyright (C) 2020-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
#
#: Source: <https://github.com/divnix/digga/blob/bca4b89f497b8553dd9c0006e85c65e3e2937743/src/importers.nix#L61-L114>
{l}: let
  /*
  rakeMapLeaves _path_ _function_

  Recursively collect the nix files of _path_ into attrs, applying a function to
  each value along the way.

  ## Output Format

  An attribute set where all `.nix` files and directories with `default.nix` in them
  are mapped to keys that are either the file with .nix stripped or the folder name.
  All other directories are recursed further into nested attribute sets with the same format.

  ## Example

  Given the following input tree:

  ```
  .
  ├── base.nix
  ├── core
  │  └── default.nix
  └── main
    ├── dev.nix
    └── os
        └── default.nix
  ```

  Then:

  ```
  nix-repl> rakeMapLeaves ./. (x: x)
  => {
      base = base.nix;
      core = ./core;
      main = {
        dev = ./main/dev.nix;
        os = ./main/os;
      };
    }
  ```
  */
  rakeMapLeaves = dirPath: fn: let
    seive = file: type:
    # Only rake `.nix` files or directories
      (type == "regular" && l.hasSuffix ".nix" file) || (type == "directory");

    collect = file: type: {
      name = l.removeSuffix ".nix" file;
      value = let
        path = dirPath + "/${file}";
      in
        if
          (type == "regular")
          || (type == "directory" && l.pathExists (path + "/default.nix"))
        then fn path
        # recurse on directories that don't contain a `default.nix`
        else rakeMapLeaves path fn;
    };

    files = l.filterAttrs seive (l.readDir dirPath);
  in
    l.filterAttrs (_n: v: v != {}) (l.mapAttrs' collect files);
in
  rakeMapLeaves
