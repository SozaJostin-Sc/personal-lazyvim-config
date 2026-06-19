return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          on_attach = function(client, buffer)
            vim.keymap.set("n", "<leader>co", function()
              client:exec_cmd({
                command = "_typescript.organizeImports",
                arguments = { vim.api.nvim_buf_get_name(0) },
              })
            end, { buffer = buffer, desc = "Organizar Imports (TS)" })

            vim.keymap.set("n", "<leader>ci", function()
              client:exec_cmd({
                command = "_typescript.addMissingImports",
                arguments = { vim.api.nvim_buf_get_name(0) },
              })
            end, { buffer = buffer, desc = "Añadir Imports faltantes (TS)" })
          end,
          settings = {
            typescript = {
              updateImportsOnFileMove = { enabled = "always" },
              inlayHints = {
                parameterNames = { enabled = "all" },
                variableTypes = { enabled = true },
              },
            },
          },
        },
      },
    },
  },
}
