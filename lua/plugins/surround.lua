return {
  "nvim-mini/mini.surround",
  -- MODO DE USO RÁPIDO (Cursor sobre el texto):
  --   sa + texto + símbolo  -> Añadir alrededor (ej: saw"  -> "palabra")
  --   sd + símbolo         -> Borrar entorno     (ej: sd"   -> palabra)
  --   sr + viejo + nuevo    -> Cambiar entorno    (ej: sr'"  -> 'a' por "a")
  --   t                    -> Atajo para etiquetas HTML/JSX (ej: sawt div)
  opts = {},
}
