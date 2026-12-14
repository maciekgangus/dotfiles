#!/usr/bin/env bash
# Makes Brave darken light web pages by overriding its launcher for this user.
# Undo: rm the .desktop files listed below from ~/.local/share/applications
set -euo pipefail
dst="$HOME/.local/share/applications"
mkdir -p "$dst"
for name in brave-browser.desktop com.brave.Browser.desktop; do
  src="/usr/share/applications/$name"
  [ -f "$src" ] || continue
  sed -E 's#^(Exec=/usr/bin/brave-browser-stable)#\1 --enable-features=WebContentsForceDark#' "$src" >"$dst/$name"
  echo "wrote   $dst/$name"
done
