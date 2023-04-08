# SPDX-FileCopyrightText: 2023 Chris Montgomery <chris@cdom.io>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  l,
  inputs,
  cell,
}: {
  maxRatio = h: "bestvideo[height<=?${l.toString h}][fps<=?30]+bestaudio/best[height<=?${
    l.toString h
  }][fps<=?30]";
}
