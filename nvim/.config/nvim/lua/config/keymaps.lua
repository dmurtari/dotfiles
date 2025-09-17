-- Shorten function name
local function keymap (mode, lhs, rhs, desc)
  vim.api.nvim_set_keymap(mode, lhs, rhs, { desc = desc, noremap = true, silent = true })
end

--Remap space as leader key
keymap("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

