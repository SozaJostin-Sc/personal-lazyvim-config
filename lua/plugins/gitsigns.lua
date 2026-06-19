return {
  "lewis6991/gitsigns.nvim",
  opts = {
    current_line_blame = true, -- Activa el texto virtual en la línea actual
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = "eol", -- 'eol' lo pone al final de la línea
      delay = 500,           -- Tiempo en milisegundos antes de que aparezca
    },
  },
}
