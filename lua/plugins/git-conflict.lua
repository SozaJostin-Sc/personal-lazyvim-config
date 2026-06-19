return {
  "akinsho/git-conflict.nvim",
  version = "*",
  -- MODO DE USO RÁPIDO (Cuando hay un conflicto de Git en el archivo):
  --   co -> Quedarse con lo tuyo / actual (Choose Ours)
  --   ct -> Quedarse con lo de ellos / entrante (Choose Theirs)
  --   cb -> Quedarse con AMBOS cambios (Choose Both)
  --   c0 -> No quedarse con NINGUNO (Choose None)
  --   [x -> Ir al conflicto anterior
  --   ]x -> Ir al siguiente conflicto
  config = function()
    require("git-conflict").setup({
      default_mappings = true, -- Activa los atajos listados arriba ('co', 'ct', etc.)
      disable_diagnostics = false, -- Evita que el LSP te llene la pantalla de errores por la sintaxis rota del conflicto
      highlights = {
        incoming = "DiffText",
        current = "DiffAdd",
      },
    })
  end,
}
