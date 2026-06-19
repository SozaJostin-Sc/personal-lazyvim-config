return {
  -- 1. Desactivamos el bufferline por defecto de LazyVim
  { "akinsho/bufferline.nvim", enabled = false },

  {
    "romgrk/barbar.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    init = function()
      vim.g.barbar_auto_setup = false
    end,
    opts = {
      animation = true,
      clickable = true,
      auto_hide = false,

      icons = {
        buffer_index = false,
        filetype = { enabled = true },

        -- Separadores elegantes y minimalistas
        separator = { left = "│", right = "" },
        separator_at_end = false,

        button = "×",

        modified = { button = "●" },

        -- Configuración para pestañas fijadas
        pinned = {
          button = "📌",
          filename = true
        },

        diagnostics = {
          [vim.diagnostic.severity.ERROR] = { enabled = true, icon = " " },
          [vim.diagnostic.severity.WARN]  = { enabled = true, icon = " " },
        },
      },

      -- Control de nombres para mantener todo alineado y simétrico
      maximum_padding = 4,
      minimum_padding = 1,
      maximum_length = 30,
      semantic_letters = true,
    },
  }
}
