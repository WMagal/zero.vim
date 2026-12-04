local p = require("zero.palette").colors

local M = {}

function M.apply()
    local groups = {
        -- Completion manu
        BlinkCmpMenu = {
            fg = p.fg,
            bg = p.bg_alt,
        },

        BlinkCmpMenuBorder = {
            fg = p.crimson,
            bg = p.bg_alt,
        },

        BlinkCmpMenuSelection = {
            fg   = p.white,
            bg   = p.surface_light,
            bold = true,
        },

        -- Scrollbar
        BlinkCmpScrollBarThum = {
            bg = p.zero_red,
        },

        BlinkCmpScrollBarGutter = {
            bg = p.surface,
        },

        -- Labels
        BlinkCmpLabel = {
            fg = p.fg,
        },

        BlinkCmpLabelMatch = {
            fg   = p.saber_glow,
            bold = true,
        },

        BlinkCmpLabelDeprecated = {
            fg            = p.muted,
            strikethrough = true,
        },

        BlinkCmpLabelDetail = {
            fg = p.muted,
        },

        BlinkCmpLabelDescription = {
            fg = p.fg_alt,
        },

        BlinkCmpSource = {
            fg     = p.muted,
            italic = true,
        },

        BlinkCmpGhostText = {
            fg     = p.subtle,
            italic = true,
        },

        -- Completion types
        BlinkCmpKind = {
            fg = p.fg_alt,
        },

        BlinkCmpKindFunction = {
            fg = p.crystal,
        },

        BlinkCmpKindMethod = {
            fg = p.crystal_light,
        },

        BlinkCmpKindVariable = {
            fg = p.fg_alt,
        },

        BlinkCmpKindProperty = {
            fg = p.gold,
        },

        BlinkCmpKindField = {
            fg = p.crystal_light,
        },

        BlinkCmpKindClass = {
            fg = p.gold,
        },

        BlinkCmpKindStruct = {
            fg = p.gold_dim,
        },

        BlinkCmpKindKeyword = {
            fg = p.armor_red,
        },

        BlinkCmpKindSnippet = {
            fg = p.saber,
        },

        BlinkCmpKindFile = {
            fg = p.crystal,
        },

        -- Documentation
        BlinkCmpDoc = {
            fg = p.fg,
            bg = p.bg_alt,
        },

        BlinkCmpDocBorder = {
            fg = p.crimson,
            bg = p.bg_alt,
        },

        BlinkCmpDocSeparator = {
            fg = p.subtle,
        },

        -- Signature help
        BlinkCmpSignatureHelp = {
            fg = p.fg,
            bg = p.bg_alt,
        },

        BlinkCmpSignatureHelpBorder = {
            fg = p.zero_red,
            bg = p.bg_alt,
        },

        BlinkCmpSignatureHelpActiveParameter = {
            fg   = p.saber,
            bold = true,
        },
    }

    for name, opts in pairs(groups) do
        vim.api.nvim_set_hl(0, name, opts)
    end
end

return M

