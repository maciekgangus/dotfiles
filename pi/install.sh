#!/usr/bin/env bash
# Installs pi (coding agent) into ~/.local and links its config from this repo.
# Same on macOS and Fedora. Secrets (auth.json, sessions) stay in ~/.pi/agent, never here.
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/agent"
DST="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"
BK="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
PKG=@earendil-works/pi-coding-agent

command -v npm >/dev/null || { echo "npm not found (Fedora: sudo dnf install nodejs, macOS: brew install node)"; exit 1; }

# user prefix: no sudo on Fedora (/usr/local is root-owned), same path on macOS
if ! command -v pi >/dev/null || [ "${1:-}" = "--update" ]; then
  npm install -g --prefix "$HOME/.local" --ignore-scripts "$PKG"
fi
echo "pi $("$HOME/.local/bin/pi" --version 2>/dev/null || pi --version)"

mkdir -p "$DST"
for f in settings.json models.json web-search.json; do
  dst="$DST/$f"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    [ "$(readlink -f "$dst")" = "$(readlink -f "$SRC/$f")" ] && { echo "ok      $dst"; continue; }
    mkdir -p "$BK"; mv "$dst" "$BK/$(echo "$dst" | tr / _)"; echo "backup  $dst -> $BK"
  fi
  ln -s "$SRC/$f" "$dst"; echo "linked  $dst"
done

# install the packages declared in settings.json (pi-web-access)
"$HOME/.local/bin/pi" update --extensions </dev/null || true
