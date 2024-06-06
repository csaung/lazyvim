return {
  "neovim/nvim-lspconfig",
  opts = {
    autoformat = false,
    servers = {
      pyright = {
        root_dir = function()
          return vim.fn.getcwd()
        end,
      },
    },
  },
}
