{
  lib,
  self,
  config,
  ...
}:
let
  inherit (self.lib.devshell) pkg pkg';
in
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
