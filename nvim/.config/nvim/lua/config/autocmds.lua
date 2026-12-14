-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- OLED: force true-black backgrounds on any colorscheme
local function oled()
  for _, g in ipairs({ "Normal", "NormalNC", "NormalFloat", "SignColumn", "EndOfBuffer", "LineNr", "FoldColumn", "StatusLine", "StatusLineNC", "WinSeparator", "NeoTreeNormal", "NeoTreeNormalNC", "TabLineFill" }) do
    vim.api.nvim_set_hl(0, g, vim.tbl_extend("force", vim.api.nvim_get_hl(0, { name = g, link = false }), { bg = "#000000" }))
  end
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = oled })
vim.schedule(oled)
