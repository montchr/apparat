{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;
  fontWeights = let
    w = {
      thin = 100;
      extralight = 200;
      light = 300;
      regular = 400;
      medium = 500;
      semibold = 600;
      bold = 700;
      extrabold = 800;
      heavy = 900;
    };
    aliases = {
      normal = w.regular;
      black = w.heavy;
      demibold = w.semibold;
    };
  in
    w // aliases;
in rec {
  inherit fontWeights;
  weightValToName = value: l.findFirst (_n: v: v == value) fontWeights;
}
