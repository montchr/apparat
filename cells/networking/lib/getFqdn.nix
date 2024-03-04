# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-FileCopyrightText: Copyright (C) 2019-2022 Divnix and the Digga contributors
# SPDX-License-Identifier: GPL-3.0-or-later OR MIT
# Source: <https://github.com/divnix/digga/blob/0595ae70cdb5ccf1ab031199fe98551c4b378bd9/src/generators.nix>
_:
/*
Determine the fully-qualified domain name (FQDN) for a NixOS system.

Types: { String :: C } -> String
*/
nixosConfiguration: let
  net = nixosConfiguration.config.networking;
  fqdn =
    if (net ? domain) && (net.domain != null)
    then "${net.hostName}.${net.domain}"
    else net.hostName;
in
  fqdn
