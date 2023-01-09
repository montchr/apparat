{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in rec {
  isDarwin = l.hasSuffix "-darwin";
  isLinux = l.hasSuffix "-linux";
  # FIXME:
  # eachDarwinSystem = l.genAttrs (l.filter isDarwin supportedSystems);
  # eachLinuxSystem = l.genAttrs (l.filter isLinux supportedSystems);
}
