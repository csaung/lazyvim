-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/lazyvim/lazyvim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

map("n", "q", "<Nop>", { noremap = true, silent = true })
map("n", "Q", "<Nop>", { noremap = true, silent = true })
