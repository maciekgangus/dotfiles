# terminal-setup

Ghostty + tmux + zsh (Starship) + a Claude usage widget. One repo, two platforms:

| Folder | What | Platform |
|---|---|---|
| `common/` | `tmux.conf`, `zshrc`, `starship.toml`, `bin/*`, `wire-claude.sh` | macOS and Fedora (zsh/tmux branches inside the file) |
| `macos/` | `ghostty-config` (Homebrew tmux path, Cmd+B tweak) | macOS only |
| `fedora/` | `ghostty-config` (Fedora paths) | Fedora/Linux only |

`install.sh` detects the OS and picks the right Ghostty file. Nothing else differs per platform.

```bash
bash terminal-setup/install.sh     # symlinks; old files are backed up, never deleted
bash terminal-setup/common/wire-claude.sh   # optional, once
```

Right side of the tmux bar: CPU / RAM / SWP / battery as fill-meters (`common/bin/stat-pill`), then the clock.

Secrets (e.g. `SOURCEGRAPH_ACCESS_TOKEN`) live in `~/.config/secrets.zsh` (chmod 600),
sourced by `zshrc`, and are not part of this repo.

Prompt notes: AWS shows only when `AWS_PROFILE` is set; Kubernetes context is always on
(narrow it with `detect_files` in `[kubernetes]`); `pyenv`/`sdk` are lazy-loaded.
