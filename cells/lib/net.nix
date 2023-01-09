{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
in {
  uri = import ./net/uri.nix {inherit l;};
  normalize-ip6-addr = import ./net/normalize-ip6-addr.nix {inherit l;};
}
