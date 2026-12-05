local p = require("zero.palette").colors

local M = {}

-- Creates a Lualine theme for a specific mode
local function mode(accent)
    return {
        a = {
            fg  = p.bg,
            bg  = accent,
            gui = "bold",
        },

        b = {
            fg = p.fg,
            bg = p.surface_light,
        },

        c = {
            fg = p.fg_alt,
            bg = p.bg_alt,
        },

        x = {
            fg = p.fg_alt,
            bg = p.bg_alt,
        },

        y = {
            fg = p.fg,
            bg = p.surface_light,
        },

        z = {
            fg  = p.bg,
            bg  = accent,
            gui = "bold",
        },
    }
end

function M.get()
    return {
        -- Zero armor
        normal = mode(p.armor_red),

        -- Z-saver activated
        insert = mode(p.saber),

        -- Helmet crystal
        visual = mode(p.crystal),

        -- Critical state
        replace = mode(p.error),

        -- System commands
        command = mode(p.gold),
        
        -- Terminal mode
        terminal = mode(p.crystal_light),

        -- Unfocused windows
        inactive = {
            a = {fg = p.muted, bg = p.bg_alt},
            b = {fg = p.muted, bg = p.bg_alt},
            c = {fg = p.muted, bg = p.bg},
            x = {fg = p.muted, bg = p.bg},
            y = {fg = p.muted, bg = p.bg_alt},
            z = {fg = p.muted, bg = p.bg_alt},
        },
    }
end

return M

