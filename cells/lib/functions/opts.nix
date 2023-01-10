# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: {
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
