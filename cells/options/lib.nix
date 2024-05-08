# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  l = inputs.nixpkgs.lib // builtins;
in
{
  /*
    Creates an Option attribute set for a boolean value option, enabled by default.

    Equivalent to `nixpkgs.lib.mkEnableOption`, but with a default value of `true`.

    ## Types

    String -> Option

    TODO: `Option` not a proposed type: <https://typednix.dev/specification/types.html>
  */
  mkDisableOption =
    name:
    (l.mkEnableOption (l.mdDoc name))
    // {
      default = true;
      example = false;
    };

  mkOpt = type: default: l.mkOption { inherit type default; };

  mkOpt' =
    type: default: description:
    l.mkOption { inherit type default description; };

  mkBoolOpt =
    default:
    l.mkOption {
      inherit default;
      type = l.types.bool;
      example = true;
    };
}
