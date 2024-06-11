-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.opt.background = "dark"
vim.cmd("colorscheme oxocarbon")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "LspInlayHint", { fg = "#9DA9A0" })
