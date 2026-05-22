--[[return {
  "AlexvZyl/nordinordic",
  lazy = false,
  priority = 1000,
  config = function()
    require("nordic").setup({
      bold_keywords = false,
      -- Enable italic comments.
      italic_comments = true,
      transparent = {
        -- Enable transparent background.
        bg = true,
        -- Enable transparent background for floating windows.
        float = true,
      },
    })
    require("nordic").load()
  end,
} 
]]

return {
  {
    "shaunsingh/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- 1. Configuración previa del tema
      vim.g.nord_disable_background = true
      vim.g.nord_italic = true

      -- 2. Cargar el esquema de colores (ESTO VA PRIMERO)
      vim.cmd([[colorscheme nord]])

      -- 3. Definir todos los grupos que queremos transparentes
      local transparent_groups = {
        "Normal",
        "NormalNC",
        "SignColumn",
        "NormalFloat",
        "FloatBorder",
        "TelescopeNormal",
        "TelescopeBorder",
        "NvimTreeNormal",
        "NeoTreeNormal",
      }
      for _, group in ipairs(transparent_groups) do
        vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
      end

      -- 4. Aplicar los parches de visibilidad para C# / Blazor y carpetas
      -- Unificamos 'fixes' y 'highlights' en una sola tabla para que sea más limpio
      local overrides = {
        -- Carpetas generales
        Directory = { fg = "#88C0D0", bold = true },

        -- Neo-tree (Específico para proyectos .NET: bin, obj, etc.)
        NeoTreeDirectoryName = { fg = "#88C0D0" },
        NeoTreeDirectoryIcon = { fg = "#88C0D0" },
        NeoTreeGitIgnored = { fg = "#7B88A1", italic = true }, -- El gris claro que salva el contraste
        NeoTreeDotfile = { fg = "#81A1C1" },
        NeoTreeRootName = { fg = "#81A1C1", bold = true },
        NeoTreeFileName = { fg = "#D8DEE9" },

        -- Comentarios y Git (Treesitter)
        ["@comment"] = { fg = "#7B88A1" },
        GitSignsAdd = { fg = "#A3BE8C" },

        -- NvimTree (por si acaso lo usas)
        NvimTreeFolderName = { fg = "#88C0D0" },
        NvimTreeGitIgnored = { fg = "#7B88A1" },
      }

      for group, setting in pairs(overrides) do
        setting.bg = "NONE" -- Forzamos transparencia en cada uno
        vim.api.nvim_set_hl(0, group, setting)
      end
    end,
  },
}
--[[return {
  "olimorris/onedarkpro.nvim",
  priority = 1000,
  lazy = false,
  config = function()
    require("onedarkpro").setup({
    
    })

    -- Cargar el esquema de colores
    vim.cmd("colorscheme onedark")
  end,
}
]]

--[[return {
  "loctvl842/monokai-pro.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("monokai-pro").setup({
      transparent_background = true
    })
    vim.cmd.colorscheme("monokai-pro")
  end,
} ]]
