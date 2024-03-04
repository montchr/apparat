# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  l = inputs.nixpkgs.lib // builtins;

  makeLuaBlock = title: content: ''
    --: ${title} {{{
    ${content}
    --: }}}
  '';

  makeLuaPlugin = attrs:
    attrs
    // {
      type = "lua";
      config =
        l.optionalString
        (attrs ? config && attrs.config != null)
        (makeLuaBlock attrs.plugin.pname attrs.config);
    };
in {
  inherit makeLuaBlock makeLuaPlugin;

  makeLuaPlugin' = plugin: config: makeLuaPlugin {inherit plugin config;};
}
