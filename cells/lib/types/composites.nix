args: rec {
  host = import ./_host.nix (args // {inherit net user;});
  net = import ./_net.nix args;
  user = import ./_user.nix args;
}
