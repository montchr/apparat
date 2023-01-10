# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in {
  mkOpt = type: default: l.mkOption {inherit type default;};

  mkOpt' = type: default: description:
    l.mkOption {inherit type default description;};

  mkBoolOpt = default:
    l.mkOption {
      inherit default;
      type = l.types.bool;
      example = true;
    };
}
