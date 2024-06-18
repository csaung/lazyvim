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
      gopls = {
        settings = {
          gopls = {
            env = {
              GOPACKAGESDRIVER = "./bazel/scripts/gopackagesdriver.sh",
            },
            directoryFilters = {
              "-bazel-bin",
              "-bazel-out",
              "-bazel-testlogs",
              "-bazel-Verkada-Backend",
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
