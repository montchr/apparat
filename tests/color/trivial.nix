{ self, ... }:
let
  inherit (self.lib.color) reversePolarity withHexPrefixes;
in
{
  flake.tests.color__trivial = {
    reversePolarity = {
      testReverseDark = {
        expr = reversePolarity "dark";
        expected = "light";
      };
      testReverseLight = {
        expr = reversePolarity "light";
        expected = "dark";
      };
    };
    testWithHexPrefixes = {
      expr = withHexPrefixes {
        "base00" = "aabbcc";
        "base01" = "#b4d455";
        "base02" = "663399";
      };
      expected = {
        "base00" = "#aabbcc";
        "base01" = "#b4d455";
        "base02" = "#663399";
      };
    };
  };
}
