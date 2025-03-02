# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# NOTE: Duplicate values are intentional.
# Ref: <https://github.com/tinted-theming/base16-fzf/blob/0b01bc99b9a15b16cf194241e4b288eb4c511a21/templates/default.mustache>
{ colors }:
with colors;
# FIXME: these do not match the semantic aliases of root.color.genAliases
{
  "bg" = base00;
  "bg+" = base01;
  "fg" = base04;
  "fg+" = base06;
  "header" = base0D;
  "hl" = base0D;
  "hl+" = base0D;
  "info" = base0A;
  "marker" = base0C;
  "pointer" = base0C;
  "prompt" = base0A;
  "spinner" = base0C;
}
