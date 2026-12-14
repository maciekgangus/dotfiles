return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Upewniamy się, że tabele istnieją
      opts.servers = opts.servers or {}
      opts.setup = opts.setup or {}

      -- 1. Odpalamy basedpyright
      opts.servers.basedpyright = {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "basic",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
            },
          },
        },
      }

      -- 2. Bezwzględnie usuwamy standardowego pyrighta z pamięci LazyVima
      opts.servers.pyright = nil

      -- 3. Blokujemy domyślny konfigurator, żeby nie próbował wskrzesić starego pyrighta
      opts.setup.pyright = function()
        return true
      end
    end,
  },
}
