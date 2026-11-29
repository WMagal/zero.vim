local M = {}

function M.load()
    if vim.g.colors_name then
        vim.cmd("highlight clear")
    end

    vim.o.termguicolors = true
    vim.o.background    = "dark"

    vim.g.colors_name = "zero"

    -- Core
    require("zero.highlights").apply()

    -- Syntax and semantics
    require("zero.groups.treesitter").apply()
    require("zero.groups.diagnostics").apply()
    require("zero.groups.lsp").apply()

    -- Plugin integrations
    require("zero.integrations.gitsigns").apply()
    require("zero.integrations.telescope").apply()
    require("zero.integrations.blink").apply()
    require("zero.integrations.neotree").apply()
end

return M

