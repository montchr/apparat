{
  lib,
  self,
  config,
  ...
}:
let
  inherit (self.lib.devshell) pkg pkg';
in
# FIXME: not yet working
# categorised' = categorised apparat.devshellCategories;
# general = categorised'.general.pkg;
# maintenance' = categorised'.maintenance.pkg';
# (general nixpkgs.just)
# (maintenance' "inspect-lock" nixpkgs.nix-melt)
# FIXME:
# cats = apparat.devshellCategories;
{
  perSystem =
    { pkgs, ... }:
    {
      devshells.default = {
        devshell.name = "apparat";
        devshell.packages = [
          pkgs.alejandra
          pkgs.deadnix
          pkgs.deadnix
          pkgs.fd
          pkgs.gh # FIXME: remove, unnecessary
          pkgs.nodePackages.eslint
          pkgs.nodePackages.prettier
          pkgs.nodePackages.prettier-plugin-toml
          pkgs.ripgrep
          pkgs.shfmt
          pkgs.statix
          pkgs.treefmt
        ];
        devshell.startup.prettier-plugin-toml = lib.stringsWithDeps.noDepEntry ''
          export NODE_PATH="${pkgs.nodePackages.prettier-plugin-toml}/lib/node_modules"
        '';
        commands = [
          (pkg "general" pkgs.just)
          (pkg "legal" pkgs.reuse)

          (pkg' "inspect-lock" "maintenance" pkgs.nix-melt)

          {
            name = "fmt";
            help = "apply formatting fixes to files (default: all project files)";
            category = "maintenance";
            command = ''
              ${pkgs.treefmt}/bin/treefmt --no-cache -- $@
            '';
          }
        ];
      };
    };
}
