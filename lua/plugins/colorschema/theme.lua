return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg         = "#07070B",
        dark_bg    = "#050508",
        darker_bg  = "#040406",
        lighter_bg = "#202023",

        fg         = "#F9E7C4",
        dark_fg    = "#bbad93",
        light_fg   = "#faebcd",
        bright_fg  = "#fbedd3",
        muted      = "#5d5d63",

        red        = "#b78b72",
        yellow     = "#ffe8ab",
        orange     = "#c29c87",
        green      = "#dd9887",
        cyan       = "#f1d98b",
        blue       = "#dfbd88",
        purple     = "#a76f6f",
        brown      = "#745e51",

        bright_red    = "#d59d7e",
        bright_yellow = "#ffe599",
        bright_green  = "#ffa893",
        bright_cyan   = "#fff08d",
        bright_blue   = "#fed28b",
        bright_purple = "#c57f80",

        accent               = "#dfbd88",
        cursor               = "#F9E7C4",
        foreground           = "#F9E7C4",
        background           = "#07070B",
        selection             = "#202023",
        selection_foreground = "#F9E7C4",
        selection_background = "#202023",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
