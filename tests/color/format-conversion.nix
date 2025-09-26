{ self, ... }:
let
  inherit (self.lib.color) hexToRgb rgbToHex;
in
{
  flake.tests.color__formatConversion = {
    hexToRgb = {
      testRgb = {
        expr = hexToRgb "#663399";
        expected = {
          r = 102;
          g = 51;
          b = 153;
        };
      };
      testRgba = {
        expr = hexToRgb "#663399ff";
        expected = {
          r = 102;
          g = 51;
          b = 153;
          a = 1.0;
        };
      };
    };
    rgbToHex = {
      testRgb = {
        expr = rgbToHex {
          r = 102;
          g = 51;
          b = 153;
        };
        expected = "#663399";
      };
      testRgba = {
        expr = rgbToHex {
          r = 102;
          g = 51;
          b = 153;
          a = 0.6;
        };
        expected = "#66339999";
      };
    };
  };
}
