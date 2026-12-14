# dotfiles

Single source of truth for my Fedora workstation config.

```bash
bash install.sh   # symlinks all user configs; old files are backed up
```

| Directory | What | How to install |
|---|---|---|
| `terminal-setup/` | Ghostty, tmux, zsh + Starship, Claude usage widget | `install.sh` |
| `nvim/` | Neovim (LazyVim) | `install.sh` |
| `brave/` | OLED black theme, dark mode for light pages | `install.sh` + load the theme once |
| `zsh/` | `.zshenv` | `install.sh` |
| `git/` | Shared git settings (identity stays local) | `install.sh` |
| `claude/` | Claude Code global instructions and keybindings | `install.sh` |
| `tablet/` | Huion tablet (OpenTabletDriver) mapped to the Aorus monitor, GNOME | `bash tablet/install.sh` |
| `ssh/` | SSH client config | `stow ssh` (or symlink `.ssh_config`) |
| `fedora/` | Firewall/SSH lockdown, GPU undervolt, keyring unlock | see [`fedora/README.md`](fedora/README.md) |

This repo is public: secrets go to `~/.config/secrets.zsh` (chmod 600), and network
details belong in a private repo.
