# dotfiles

Personal config for Fedora.

| Directory | What | How to install |
|---|---|---|
| `terminal-setup/` | Ghostty, tmux, zsh + Starship, Claude usage widget | `bash terminal-setup/install.sh` |
| `nvim/` | Neovim (LazyVim) | `stow nvim` (or symlink `.config/nvim`) |
| `tablet/` | Huion tablet (OpenTabletDriver) mapped to the Aorus monitor, GNOME | `bash tablet/install.sh` |
| `ssh/` | SSH client config | `stow ssh` (or symlink `.ssh_config`) |
| `fedora/` | System tweaks: GPU undervolt, keyring unlock | see [`fedora/README.md`](fedora/README.md) |

See [`terminal-setup/README.md`](terminal-setup/README.md) for details.
Secrets never live here: use `~/.config/secrets.zsh` (chmod 600).
