#!/usr/bin/env bash
# Installs the terminal setup by symlinking from this repo.
#   common/  -> shared by every OS (tmux, zsh, starship, bin/*)
#   macos/   -> Ghostty on macOS
#   fedora/  -> Ghostty on Fedora/Linux
# Old files are moved (not deleted) into ~/.terminal-setup-backup-<timestamp>.
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMON="$SRC/common"
BK="$HOME/.terminal-setup-backup-$(date +%Y%m%d-%H%M%S)"

case "$(uname -s)" in
  Darwin) OS=macos;  GHOSTTY_SRC="$SRC/macos/ghostty-config" ;;
  Linux)  OS=fedora; GHOSTTY_SRC="$SRC/fedora/ghostty-config" ;;
  *) echo "unsupported OS: $(uname -s)"; exit 1 ;;
esac
echo "platform: $OS"

link() {
  local src=$1 dst=$2
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ] && { echo "ok      $dst"; return; }
    mkdir -p "$BK"; mv "$dst" "$BK/$(echo "$dst" | tr / _)"
    echo "backup  $dst -> $BK"
  fi
  ln -s "$src" "$dst"; echo "linked  $dst"
}

# validate tmux config on a throwaway socket before touching anything
tmux -L ts-check -f "$COMMON/tmux.conf" new-session -d -s chk
err=$(tmux -L ts-check show-messages 2>/dev/null | grep -iE 'error|unknown|invalid|not found' || true)
tmux -L ts-check kill-server 2>/dev/null || true
if [ -n "$err" ]; then echo "tmux config problem, aborting:"; echo "$err"; exit 1; fi
echo "tmux config validates"

# a dangling ~/.config/ghostty dir-symlink (from an older repo layout) blocks mkdir
[ -L "$HOME/.config/ghostty" ] && [ ! -e "$HOME/.config/ghostty" ] && rm "$HOME/.config/ghostty"

link "$COMMON/tmux.conf"      "$HOME/.tmux.conf"
link "$GHOSTTY_SRC"           "$HOME/.config/ghostty/config"
link "$COMMON/zshrc"          "$HOME/.zshrc"
link "$COMMON/starship.toml"  "$HOME/.config/starship.toml"
for f in tmux-start claude-usage-cache claude-usage-segment stat-pill; do
  link "$COMMON/bin/$f" "$HOME/.local/bin/$f"
done

GHOSTTY_BIN=$(command -v ghostty || echo /Applications/Ghostty.app/Contents/MacOS/ghostty)
[ -x "$GHOSTTY_BIN" ] && "$GHOSTTY_BIN" +validate-config || true
tmux info >/dev/null 2>&1 && { tmux source-file "$HOME/.tmux.conf" && echo "reloaded running tmux"; } || true
echo; echo "Claude usage widget: run  bash $COMMON/wire-claude.sh  once (optional)."
echo "Done. Close all Ghostty windows and open a new one."
