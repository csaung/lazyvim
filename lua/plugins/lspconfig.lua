local function get_env_opts()
  local opts = {
    clangd = {
      filetypes = { "c", "cpp", ".h", ".hpp" },
    },
    pylsp = {
      settings = {
        pylsp = {
          plugins = {
            pyflakes = { enabled = false },
            pylint = { enabled = false },
          },
        },
      },
    },
  }

  local bazel_config = {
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
  }

  if string.match(vim.fn.getcwd(), "Verkada%-Backend$") then
    for k, v in pairs(bazel_config) do
      opts[k] = v
    end
  end

  return opts
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = get_env_opts(),
  },
}
