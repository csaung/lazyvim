local lspconfig_opts = {
  default = {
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
  },

  backend = {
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
  },
}

local function get_env()
  if vim.fn.getcwd() == "/Users/chris.aung/repos/Verkada-Backend" then
    return lspconfig_opts["backend"]
  end

  return lspconfig_opts["default"]
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = get_env(),
  },
}
