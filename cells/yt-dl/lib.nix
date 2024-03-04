# SPDX-FileCopyrightText: 2023-2024 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  inputs,
  cell,
}: {
  maxRatio = h: "bestvideo[height<=?${builtins.toString h}][fps<=?30]+bestaudio/best[height<=?${
    builtins.toString h
  }][fps<=?30]";
}
