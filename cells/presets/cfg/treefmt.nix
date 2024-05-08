# SPDX-FileCopyrightText: 2022-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
#
###: https://github.com/numtide/treefmt/wiki
#
{
  formatter = {
    nix = {
      command = "nixfmt";
      includes = [ "*.nix" ];
    };
    prettier = {
      command = "prettier";
      options = [ "--write" ];
      includes = [
        "*.cjs"
        "*.css"
        "*.html"
        "*.js"
        "*.json"
        "*.jsx"
        "*.md"
        "*.mdx"
        "*.mjs"
        "*.scss"
        "*.ts"
        "*.tsx"
        "*.yaml"
        "*.yml"
      ];
      excludes = [ ];
    };
    shell = {
      command = "shfmt";
      # shfmt will read settings from `.editorconfig` as long as no parser or
      # printer flags are passed. See `man shfmt` for details.
      options = [
        "--simplify"
        "--write"
      ];
      includes = [
        "*.sh"
        "*.bash"
      ];
    };
    toml = {
      command = "prettier";
      options = [
        "--plugin"
        "prettier-plugin-toml"
        "--write"
      ];
      includes = [ "*.toml" ];
      excludes = [ ];
    };
  };
}
