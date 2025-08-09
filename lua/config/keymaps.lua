-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
local map = LazyVim.safe_keymap_set
local harpoon = require("harpoon")
local nvim_tmux_nav = require("nvim-tmux-navigation")

map("n", "<F3>", function()
  -- execute :Neoformat
  vim.cmd("Neoformat")
end)

map("n", "<C-e>", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end)
--
map("n", "<leader>a", function()
  local bufnr = vim.api.nvim_get_current_buf()
  local file = vim.api.nvim_buf_get_name(bufnr)
  print("Adding: " .. file)
  harpoon:list():add()
end)

map("n", "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft)
map("n", "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown)
map("n", "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp)
map("n", "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight)
map("n", "<C-\\>", nvim_tmux_nav.NvimTmuxNavigateLastActive)
