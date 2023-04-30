# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.nixpkgs.lib) concatLines concatMapStrings mapAttrsToList;
  inherit (datatypes.booleans) boolToOnOffString;
  inherit (builtins) concatStringsSep head isBool last toString;

  datatypes = inputs.cells.datatypes.lib;

  formatValue = v:
    if isBool v
    then boolToOnOffString v
    else toString v;

  toArgsString = args:
    concatStringsSep " " (mapAttrsToList
      (k: v: "${k}='${formatValue v}'")
      args);

  mkSetting = name: value: ''
    yabai -m config ${name} ${formatValue value}
  '';

  mkRule = app: args: ''
    yabai -m rule --add app='${app}' ${toArgsString args}
  '';

  mkSignal = event: action: args: ''
    yabai -m signal --add event='${event}' action='${action}' ${toArgsString args}
  '';
in {
  inherit toArgsString mkRule mkSetting mkSignal;

  mkSignal' = e: a: mkSignal e a {};

  /*
  @partial
  */
  mkRules = concatMapStrings (v: mkRule (head v) (last v));

  /*
  @partial
  */
  mkSignals = concatMapStrings mkSignal;

  toYabaiConfig = opts: concatLines (mapAttrsToList mkSetting opts);
}
