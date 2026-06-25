-- Función para hacer los grupos transparentes
local function apply_transparency()
    local groups = {
        "Normal",
        "NormalFloat",
        "FloatBorder",
        "Pmenu",
        "Terminal",
        "EndOfBuffer",
        "FoldColumn",
        "Folded",
        "SignColumn",
        "LineNr",
        "CursorLineNr",
        "NormalNC",
        "WhichKeyFloat",
        "TelescopeBorder",
        "TelescopeNormal",
        "TelescopePromptBorder",
        "TelescopePromptTitle",
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeVertSplit",
        "NeoTreeWinSeparator",
        "NeoTreeEndOfBuffer",
        -- nvim-tree
        "NvimTreeNormal",
        "NvimTreeVertSplit",
        "NvimTreeEndOfBuffer",
        -- notify
        "NotifyINFOBody",
        "NotifyERRORBody",
        "NotifyWARNBody",
        "NotifyTRACEBody",
        "NotifyDEBUGBody",
        "NotifyINFOTitle",
        "NotifyERRORTitle",
        "NotifyWARNTitle",
        "NotifyTRACETitle",
        "NotifyDEBUGTitle",
        "NotifyINFOBorder",
        "NotifyERRORBorder",
        "NotifyWARNBorder",
        "NotifyTRACEBorder",
        "NotifyDEBUGBorder",
    }

    for _, name in ipairs(groups) do
        local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
        if ok then
            hl.bg = nil
            vim.api.nvim_set_hl(0, name, hl)
        end
    end
end

-- Ejecutar la transparencia CADA VEZ que se cargue o cambie un colorscheme
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
    callback = apply_transparency,
})

-- Ejecutarlo también al inicio por si acaso
apply_transparency()

