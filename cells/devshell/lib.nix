# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  withCategory = category: (attrs: (attrs // {inherit category;}));
in {
  inherit withCategory;
  inCategory = category: builtins.map (withCategory category);
  pkg = package: {inherit package;};
  pkgAlias = name: package: {inherit name package;};
  cmd = package: withCategory {inherit package;};
}
