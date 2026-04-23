--[[ return {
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

--[[ return {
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

return {
  "loctvl842/monokai-pro.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("monokai-pro").setup()
    vim.cmd.colorscheme("monokai-pro")
  end,
}
