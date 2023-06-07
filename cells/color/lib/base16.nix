# SPDX-FileCopyrightText: Copyright (c) 2023 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (c) 2019-2023 Robert Helgesson
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
# Source: <https://gitlab.com/rycee/nur-expressions/-/blob/e62185746f8758e11a2fbca1e08e025f2b57e726/hm-modules/theme-base16/default.nix>
let
  /*
  ## Type

  RgbDecTriplet  :: { r :: Int, g :: Int, b :: Int }
  SchemePolarity :: "dark" | "light"

  derivePolarity' :: { dec :: RgbDecTriplet, threshold :: Int ? } -> SchemePolarity
  */
  derivePolarity' = {
    dec,
    threshold ? 382,
  }: let
    inherit (dec) r g b;
  in
    if r + g + b >= threshold
    then "light"
    else "dark";
in {
  inherit derivePolarity';

  /*
  Type: derivePolarity :: RgbDecTriplet -> SchemePolarity
  */
  derivePolarity = dec: derivePolarity' {inherit dec;};
}
