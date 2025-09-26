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
    { inputs', pkgs, ... }:
    let
      difftastic-16k = pkgs.difftastic.overrideAttrs (oldAttrs: {
        JEMALLOC_SYS_WITH_LG_PAGE = "16";
      });

      nix-unit = inputs'.nix-unit.packages.default.overrideAttrs (oldAttrs: {
        postInstall = ''
          wrapProgram "$out/bin/nix-unit" --prefix PATH : ${difftastic-16k}/bin
        '';
      });

    in
    {
      devshells.default = {
        devshell.name = "apparat";
        devshell.packages = [
          pkgs.alejandra
          pkgs.deadnix
          pkgs.deadnix
          pkgs.fd
          nix-unit
          pkgs.nodePackages.eslint
          pkgs.nodePackages.prettier
          pkgs.ripgrep
          pkgs.shfmt
          pkgs.statix
          pkgs.treefmt
        ];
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
