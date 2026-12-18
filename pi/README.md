# pi

Clean [pi](https://pi.dev) setup for testing models: no MCP, no skills, one extension.
Same files on macOS and Fedora.

```bash
bash pi/install.sh            # installs pi into ~/.local and links agent/* into ~/.pi/agent
bash pi/install.sh --update   # reinstall the latest pi
```

| File | What |
|---|---|
| `agent/settings.json` | default model (local Qwen), packages, MCP + tool-search off, `~/.agents/skills` excluded |
| `agent/models.json` | custom endpoints: `basalt` = local Qwen at `127.0.0.1:8080/v1` (OpenAI-compatible) |
| `agent/web-search.json` | `pi-web-access`: plain results, never calls a model itself (keyless Exa / DuckDuckGo) |

Pi writes through the symlinks, so `pi install …` or `/settings` changes show up here as git diffs.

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
