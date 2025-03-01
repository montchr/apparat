# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  root,
  self,
}:
let
  inherit (root) attrsets;
  inherit (self) userPrefValue;

  /*
    Generate a line to set a Firefox user preference.

    Types: String -> T -> String

    ## Example

    ```
    toUserPrefLine "userChrome.browser.proton.enabled" true
    => "user_pref(\"userChrome.browser.proton.enabled\", true);\n"
    ```
  */
  toUserPrefLine = n: v: ''
    user_pref("${n}", ${userPrefValue v});
  '';
in
{
  inherit toUserPrefLine userPrefValue;

  /*
    Generate lines setting Firefox user preferences from an attrset
    whose shape corresponds to user preferences namespaces.

    FIXME: many Lepton settings' structure do not work as attrs

    Types: { ${name} :: T, ... } -> String

    ## Example

    ```
    mkUserPrefLines {
      userChrome.browser = {
        proton.enabled = true;
        contentblocking.category = "strict";
      };
      layout.css.prefers-color-scheme.content-override = 2;
    }
    => ''
      user_pref("layout.css.prefers-color-scheme.content-override", 2);
      user_pref("userChrome.browser.contentblocking.category", "strict");
      user_pref("userChrome.browser.proton.enabled", true);
    ''
    ```
  */
  mkUserPrefLines =
    attrs: (l.concatStrings (l.mapAttrsToList toUserPrefLine (attrsets.lib.flatten "." attrs)));

  evalSettings =
    {
      modules,
      theme,
      extraArgs ? { },
    }:
    l.evalModules {
      modules =
        modules
        ++ (l.singleton {
          _module.args = extraArgs // {
            # FIXME: does not include builtins.toJSON ? what else?
            inherit (inputs.nixpkgs) lib;
            inherit theme;
          };
          _module.freeformType =
            with l.types;
            lazyAttrsOf (oneOf [
              bool
              int
              str
            ]);
        });
    };
}
