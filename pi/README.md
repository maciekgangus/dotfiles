# pi

Lean [pi](https://pi.dev) setup for testing models: a few extensions (below), built-in MCP
and global skills (`~/.agents/skills`) left on, images on for every model.
Same files on macOS and Fedora.

```bash
bash pi/install.sh            # installs pi into ~/.local and links agent/* into ~/.pi/agent
bash pi/install.sh --update   # reinstall the latest pi
```

| File | What |
|---|---|
| `agent/settings.json` | default model (local Qwen), packages, images on |
| `agent/models.json` | custom endpoints: `basalt` = local Qwen at `127.0.0.1:8080/v1` (OpenAI-compatible) |
| `agent/web-search.json` | `pi-web-access`: plain results, never calls a model itself (keyless Exa / DuckDuckGo) |

Pi writes through the symlinks, so `pi install …` or `/settings` changes show up here as git diffs.

## Extensions (`packages` in `agent/settings.json`)

| Package | Gives |
|---|---|
| `pi-web-access` | `web_search`, `fetch_content` (retrieval-only, keyless) |
| `cc-safety-net` | blocks destructive commands (`git reset --hard`, `rm -rf` outside the project, secret files) |
| `@juicesharp/rpiv-ask-user-question` | model can ask you a structured question (TUI) |
| `@juicesharp/rpiv-todo` | live todo overlay |
| `pi-lens` | LSP / linter / type-check diagnostics, symbol search |
| `pi-background-tasks` | `bg_run` & co for long shell jobs. `PI_BG_FEATURES=process` (zshrc) keeps its sub-agents off; its Claude Code OAuth "attribution" entrypoint is excluded in settings |

## API keys (never in this repo)

- Interactive: `/login` in pi, or `pi auth login anthropic --api-key` → stored in `~/.pi/agent/auth.json`.
- Or env vars in `~/.config/secrets.zsh` (sourced by zshrc): `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`,
  `OPENROUTER_API_KEY`, `GEMINI_API_KEY`, …
- Web search keys (optional, e.g. `braveApiKey`, `exaApiKey`): `~/.pi/agent/web-search.json` is tracked,
  so use `"$ENV_NAME"` values there, not literal keys.

## Another local / OpenAI-compatible model

Add a provider to `agent/models.json` (same shape as `basalt`), then pick it with `/model` or
`pi --model provider/id`. On the Mac there is no Basalt server: point `baseUrl` at whatever runs
there (LM Studio `http://127.0.0.1:1234/v1`, Ollama `http://127.0.0.1:11434/v1`) or use `/model`.

## Turning things off from the TUI

| What | How |
|---|---|
| a skill, an extension, built-in MCP / tool-search | `pi config` (or `/settings`), space toggles; saved to `agent/settings.json` |
| one MCP server | `/mcp` → pick server → disable |
| everything for one run | `pi --no-mcp`, `pi --no-skills` (`-ns`), `pi --no-extensions` (`-ne`) |
| permanently in the file | `"extensions": ["-builtin:mcp"]`, `"skills": ["!~/.agents/skills/**"]` |

Inline image preview inside tmux: pi turns it off under tmux (no passthrough). Image *input*
(`@file.png`, paste, `read`) works everywhere. To try preview in tmux: `PI_IMAGE_PROTOCOL=kitty pi`.
