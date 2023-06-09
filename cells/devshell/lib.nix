# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.attrs.lib) enumAttrs;
  l = inputs.nixpkgs.lib // builtins;

  # categoryFn = cats: f: (l.genAttrs (l.attrValues cats) (s: f s));
  # catFactory = cats: f: l.removeAttrs (categoryFn cats f) ["general commands"];
  # pkgFactory = cats: catFactory cats pkg;

  functionsPerCategory = fns: cats:
    l.genAttrs cats (cat: l.mapAttrs (_: fn: fn cat) fns);

  descWithHomepage = package: let
    inherit (package) meta;
  in
    meta.description
    + (l.optionalString (meta ? "homepage")
      " => <${meta.homepage}>");

  withCategory = category: (attrs: (attrs // {inherit category;}));

  pkg = category: package: {
    inherit category package;
    help = descWithHomepage package;
  };

  pkg' = category: name: package: {
    inherit name category;
    command = ''${l.getExe package} "$@"'';
    help = descWithHomepage package;
  };

  /*
  Type: [String] -> { ${fn} :: F }
  */
  categorised = functionsPerCategory {inherit pkg pkg';};
in {
  inherit
    categorised
    descWithHomepage
    functionsPerCategory
    pkg
    pkg'
    withCategory
    ;

  applyCategory = category: l.map (withCategory category);
}
