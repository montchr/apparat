# SPDX-FileCopyrightText: 2022-2023 Chris Montgomery <chris@cdom.io>
#
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: let
  inherit (inputs.cells.lib.bool) iif;
  l = inputs.nixpkgs.lib // builtins;
in rec {
  /*
  boolToYesNo :: boolean -> string

  Convert a boolean to a "yes" or "no" string.
  */
  boolToYesNo = value:
    if value
    then "yes"
    else "no";

  /*
  test _pattern_ _subject_
  :: string -> any -> bool

  Test whether a value matches a provided regex pattern exactly.
  */
  test = re: x: l.isString x && testString re x;

  /*
  testString _pattern_ _subject_
  :: string -> string -> bool

  Test whether a string matches a provided regex pattern exactly.
  */
  testString = re: x: l.match re x != null;

  /*
  transformFirstChar _func_ _string_
  :: (string -> string) -> string -> string

  Apply a function to the first character in a string.

  Example:
    transformFirstChar (s: s + s) "fnord"
    => "ffnord"
    transformFirstChar builtins.toUpper "fnord"
    => "Fnord"
  */
  transformFirstChar = f: s: (f (l.substring 0 1 s)) + l.substring 1 (-1) s;

  /*
  lowerFirstChar _subject_
  :: string -> string
  @partial

  Convert the first character of the given string to lowercase.

  Example:
    lowerFirstChar "MacOS"
    => "macOS"
  */
  lowerFirstChar = transformFirstChar l.toLower;

  /*
  upperFirstChar _subject_
  :: string -> string
  @partial

  Capitalise the first letter of the given string.

  Example:
    upperFirstChar "nixOS"
    => "NixOS"
  */
  upperFirstChar = transformFirstChar l.toUpper;

  /*
  trim :: string -> string

  Trim leading and trailing whitespace from a string.

  Example:
    trim "  FOO  "
    => "FOO"
  */
  trim = s: l.head (l.match "^[[:space:]]+|[[:space:]]+$" s);

  /*
  maybeApplyPrefix _prefix_ _str_
  :: string -> string -> any

  Prepend a string to a string if not already present.
  */
  maybeApplyPrefix = prefix: str: iif (l.hasPrefix prefix str) str (prefix + str);

  # TODO: untested, unfinished, and probably not worth it
  # simpleTitleCase = s: let
  #   words = l.splitString (trim s);
  #   lowerWords = ["of" "the" "as" "for" "but" "and" "a" "an" "or" "nor"];
  #   maybeCapFirst = s: let
  #     s' = l.toLower s;
  #   in
  #     if (! (l.elem s' lowerWords))
  #     then (upperFirstChar s)
  #     else s';
  #   words' = l.map maybeCapFirst (l.drop 1 words);
  # in
  #   l.concatStringsSep " " ([(upperFirstChar (l.head words))] ++ words');
}
