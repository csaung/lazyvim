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
}
