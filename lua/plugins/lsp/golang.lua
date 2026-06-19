return {
  { import = "lazyvim.plugins.extras.lang.go" },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              -- Shows inline hints for variable types, function returns, etc.
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
              analyses = {
                unusedparams = true, -- Warn about unused function parameters
                shadow = true,       -- Warn when a variable shadows another
              },
              staticcheck = true,    -- Enables staticcheck diagnostics natively
              completeUnimported = true, -- Auto-implements imports when autocompleting
            },
          },
        },
      },
    },
  },
}
