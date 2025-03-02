# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
_:
/*
  Given a base16 color scheme, map its values to common named aliases.

  Mapping of domain or semantic usages to Base16 color values.

  Type: aliases :: AttrSet -> AttrSet
  @partial

  FIXME: improve naming/structure/documentation...

  ## REFERENCES

  - <https://github.com/tinted-theming/base24/blob/master/styling.md>
  - <https://github.com/tinted-theming/base17/blob/master/styling.md>
  - a bottomless pit of despair at the end of history...
*/
colors:
let
  term = with colors; {
    black = base00;
    brightBlack = base08;
    red = base01;
    brightRed = base09;
    green = base02;
    brightGreen = base0A;
    yellow = base03;
    brightYellow = base0B;
    blue = base04;
    brightBlue = base0C;
    magenta = base05;
    brightMagenta = base0D;
    cyan = base06;
    brightCyan = base0E;
    white = base07;
    brightWhite = base0F;
  };

  ansi = with term; {
    "0" = black;
    "1" = red;
    "2" = green;
    "3" = yellow;
    "4" = blue;
    "5" = magenta;
    "6" = cyan;
    "7" = white;
    "8" = brightBlack;
    "9" = brightRed;
    "10" = brightGreen;
    "11" = brightYellow;
    "12" = brightBlue;
    "13" = brightMagenta;
    "14" = brightCyan;
    "15" = brightWhite;
  };
in
(with colors; {
  inherit term ansi;

  background = base00;
  foreground = base05;
  selection.bg = base05;
  selection.fg = base00;

  syntax = {
    boolean = base09;
    class = base0A;
    comments = base03;
    constant = base09;
    delimiter = base05;
    escChars = base0C;
    function = base0D;
    inherited = base0B;
    integer = base09;
    invisibles = base03;
    keyword = base0E;
    operator = base05;
    regexp = base0C;
    string = base0B;
    variable = base08;
  };

  diff = {
    inserted = base0B;
    deleted = base08;
    changed = base0E;
  };

  element = {
    tag = base08;
    attr = base09;
    ids = base0D;
    selector = base0E;
  };

  markup = {
    heading = base0D;
    bold = base0A;
    italic = base0E;
    link.text = base08;
    link.url = base09;
    list = base08;
    code = base0B;
    quote = base0C;
  };

  ui = {
    border = {
      active = base03;
      inactive = base01;
    };
    cursor = base05;
    lineHighlight = base03;
    searchText.bg = base0A;
    statusBar = {
      bg = base01;
      fg = base04;
    };
    tab = {
      bar.bg = base01;
      active.bg = base00;
      active.fg = base05;
      inactive.bg = base01;
      inactive.fg = base04;
    };
  };
})
