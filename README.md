# dotfiles

Single source of truth for my config on Fedora (workstation) and macOS.

```bash
bash install.sh   # symlinks all user configs; old files are backed up
```

| Directory | What | How to install |
|---|---|---|
| `terminal-setup/` | Ghostty, tmux, zsh + Starship, Claude usage widget (macOS + Fedora) | `install.sh` |
| `nvim/` | Neovim (LazyVim) | `install.sh` |
| `pi/` | pi coding agent: local Qwen + web search, no MCP/skills (macOS + Fedora) | `install.sh` |
| `brave/` | OLED black theme for the browser UI | load the theme once |
| `zsh/` | `.zshenv` | `install.sh` |
| `git/` | Shared git settings (identity stays local) | `install.sh` |
| `claude/` | Claude Code global instructions and keybindings | `install.sh` |
| `tablet/` | Huion tablet (OpenTabletDriver) mapped to the Aorus monitor, GNOME | `bash tablet/install.sh` |
| `ssh/` | SSH client config | `stow ssh` (or symlink `.ssh_config`) |
| `fedora/` | Firewall/SSH lockdown, GPU undervolt, keyring unlock | see [`fedora/README.md`](fedora/README.md) |

This repo is public: secrets go to `~/.config/secrets.zsh` (chmod 600), and network
details belong in a private repo.
