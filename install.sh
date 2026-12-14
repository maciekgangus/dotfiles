#!/usr/bin/env bash
# Links every user-level config from this repo. Existing files are moved, never deleted.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BK="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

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

bash "$ROOT/terminal-setup/install.sh"
link "$ROOT/nvim/.config/nvim"      "$HOME/.config/nvim"
link "$ROOT/zsh/zshenv"             "$HOME/.zshenv"
link "$ROOT/claude/CLAUDE.md"       "$HOME/.claude/CLAUDE.md"
link "$ROOT/claude/keybindings.json" "$HOME/.claude/keybindings.json"
git config --global --get-all include.path | grep -qxF "$ROOT/git/config" ||
  git config --global --add include.path "$ROOT/git/config"
[ -x /usr/bin/brave-browser ] && bash "$ROOT/brave/install.sh"
