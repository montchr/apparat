# SPDX-FileCopyrightText: Copyright (c) 2023-2025 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (c) 2017-2022 Home Manager contributors
# SPDX-License-Identifier: GPL-3.0-or-later AND MIT
# Source: <https://github.com/nix-community/home-manager/blob/3f3fa731ad0f99741d4dc98e8e1287b45e30b452/modules/programs/firefox.nix#LL40C1-L44C29>
_:
# userPrefValue _value_
pref:
let
  inherit (builtins)
    isBool
    isInt
    isString
    toJSON
    ;
in
toJSON (if isBool pref || isInt pref || isString pref then pref else toJSON pref)
