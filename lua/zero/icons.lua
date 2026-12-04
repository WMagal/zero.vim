local p = require("zero.palette").colors

local M = {}

-- Converts a unicode code point into a UTF-8 character
local icon = vim.fn.nr2char

-- Neo-tree interface icons
M.neotree = {
    icon = {
        folder_closed     = icon(0xE5FF),
        folder_open       = icon(0xE5FE),
        folder_empty      = icon(0xF0256),
        folder_empty_open = icon(0xF0DCF),
        default           = icon(0xF0219),
        highlight         = "NeoTreeFileIcon",
    },

    indent = {
        expander_collapsed = icon(0xF460),
        expander_expanded  = icon(0xF47C),
    },

    git_status = {
        symbols = {
            added     = icon(0x271A),
            modified  = icon(0xF4444),
            deleted   = icon(0x2716),
            renamed   = icon(0xF0055),
            untracked = icon(0xF128),
            ignored   = icon(0xF474),
            staged    = icon(0xF046),
            unstaged  = icon(0xF0131),
            conflict  = icon(0xE727),
        },
    },
}

-- File icons
M.devicons = {
    lua = {
        icon  = icon(0xE620),
        color = p.crystal,
        name  = "ZeroLua",
    },

    cpp = {
        icon  = icon(0xE61D),
        color = p.armor_red,
        name  = "ZeroCpp",
    },

    c = {
        icon  = icon(0xE61E),
        color = p.armor_red,
        name  = "ZeroC",
    },

    md = {
        icon  = icon(0xF0354),
        color = p.saber,
        name  = "ZeroMarkDown",
    },

    toml = {
        icon  = icon(0xF013),
        color = p.gold,
        name  = "ZeroToml",
    },
}

return M
