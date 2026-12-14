# dotfiles

Personal config for macOS and Fedora.

| Directory | What | How to install |
|---|---|---|
| `terminal-setup/` | Ghostty, tmux, zsh + Starship, Claude usage widget (macOS + Fedora) | `bash terminal-setup/install.sh` |
| `nvim/` | Neovim (LazyVim) | `stow nvim` (or symlink `.config/nvim`) |
| `ssh/` | SSH client config | `stow ssh` (or symlink `.ssh_config`) |

See [`terminal-setup/README.md`](terminal-setup/README.md) for details.
Secrets never live here: use `~/.config/secrets.zsh` (chmod 600).
