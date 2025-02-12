# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{ inputs, cell }:
let
  inherit (inputs) cells;
  inherit (cells.booleans.lib) tern;
  l = inputs.nixpkgs.lib // builtins;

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
in
{
  inherit (cells.color.lib) withHexPrefixes;
  inherit testString transformFirstChar;

  /*
    hexchars :: string[]

    List of characters allowed in a hex string.
  */
  hexchars = l.stringToCharacters "0123456789abcdef";

  /*
    Wrap a value in double quotes without escaping, coercing the value to a string
    if necessary.

    TODO: make sure this isn't *dangerous*?

    Type: (String|Int|Float|Path|Bool) -> String

    ## Examples

    Note that in these examples, the literal `\` character would NOT appear in the
    final output within a multi-line string, but is shown here for clarity.

    FIXME: unverified -- ai-generated

    ```
    quote "foo"
    => "\"foo\""
    quote "Times New Roman"
    => "\"Times New Roman\""
    quote 42
    => "\"42\""
    quote true
    => "\"true\""
    quote false
    => "\"false\""
    ```
  */
  quote = s: ''"${l.toString s}"'';

  /*
    test _pattern_ _subject_
    :: string -> any -> bool

    Test whether a value matches a provided regex pattern exactly.
  */
  test = re: x: l.isString x && testString re x;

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
  maybeApplyPrefix = prefix: str: tern (l.hasPrefix prefix str) str (prefix + str);
}
