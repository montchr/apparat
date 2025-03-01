# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ l, ... }:
/*
  Given a nested attrset and an attribute path, return the names of the
  top-level attributes whose attribute value at the given path matches a
  predicate.

  One use case may be comparing all home-manager configurations (i.e. source
  attrset) to determine whether a user (i.e. whose name may be returned in the
  resulting list) has a matching value (i.e. predicate) within a particular
  module (i.e. attrpath).

  Type: treesWithValue :: (String -> Any -> Bool) -> [String] -> AttrSet -> [String]

  Example:
    let
      users = {
        foo = { services.gpg-agent.pinentryFlavor = "gtk2"; };
        bar = { services.gpg-agent.pinentryFlavor = "gnome3"; };
      };
    in
    lib.treesWithValue (_: v: "gnome3" == v) ["services" "gpg-agent" "pinentryFlavor"] users
      => [ "bar" ]
*/
fn: path: attrs:
(l.attrNames (l.filterAttrs (k: v: (fn k (l.getAttrFromPath path v))) attrs))
