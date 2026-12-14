-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.mouse = "a" -- Wymusza obsługę myszy
vim.opt.clipboard = "unnamedplus" -- Wymusza korzystanie ze schowka systemowego
vim.opt.wrap = false -- Wyłącza irytujące zawijanie długich linii tekstu
vim.g.python3_host_prog = vim.fn.expand("~/.pyenv/versions/neovim/bin/python")
