# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  # FIXME: set automatically
  nix_version = "2.11";
  ignore = [
    ".direnv"
    ".std"
  ];
  disabled = [ "useless_parens" ];
}
