return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pylsp = {
        settings = {
          pylsp = {
            plugins = {
              pycodestyle = { enabled = false },
              black = { enabled = true },
            },
          },
        },
      },
      clangd = {
        filetypes = { "c", "cpp", ".h", ".hpp" },
      },
    },
  },
}
