# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: {
  /*
  Homebrew absolute path prefix from platform.

  NOTE: This is NOT the same as upstream's `homebrew.brewPrefix` option,
  which defaults to the equivalent of `$(brew --prefix)/bin`.
  <https://github.com/LnL7/nix-darwin/issues/596>

  Type: platformBrewPrefix :: P -> String
  */
  platformBrewPrefix = platform:
    if platform.isAarch64
    then "/opt/homebrew"
    else "/usr/local";
}
