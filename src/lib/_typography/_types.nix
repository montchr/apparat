# SPDX-FileCopyrightText: 2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (lib) types;
  inherit (cell.lib) otfWeights;

  lib = inputs.nixpkgs.lib // builtins;
in
{
  face = lib.types.submodule (
    { config, ... }:
    {
      options = {
        name = lib.mkOption {
          type = types.string;
          description = "Name of the font family.";
          # FIXME: this isn't quite right, might not have a discernable value from drv.
          default = config.package.pname;
        };

        package = lib.mkPackageOption "font package";

        weight = lib.mkOption {
          type = types.enum ((lib.attrNames otfWeights) ++ (lib.attrValues otfWeights));
          default = otfWeights.normal;
          description = "Font weight.";
        };

        size = lib.mkOption {
          type = types.int;
          description = "Size of the face.";
        };

        postScriptNamespace = lib.mkOption {
          description = "PostScript namespace prefix for the font family.";
          default = "";
          type = types.string;
        };
      };
    }
  );
}
