# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  descWithHomepage = package: with package.meta; "${description} :: <${homepage}>";
  withCategory = category: (attrs: (attrs // {inherit category;}));
in {
  inherit withCategory descWithHomepage;

  cmd = package: category: {
    inherit category package;
    help = descWithHomepage package;
  };

  cmd' = name: package: category: {
    inherit name package category;
    help = descWithHomepage package;
  };

  inCategory = category: builtins.map (withCategory category);

  pkg = package: {inherit package;};
  pkg' = name: package: {inherit name package;};
}
