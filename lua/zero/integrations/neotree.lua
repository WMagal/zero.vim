local p = require("zero.palette").colors

local M = {}

function M.apply()
    local groups = {
        -- Main window
        NeoTreeNormal = {
            fg = p.fg,
            bg = p.bg_alt,
        },

        NeoTreeNormalNC = {
            fg = p.fg_alt,
            bg = p.bg_alt,
        },

        NeoTreeEndOfBuffer = {
            fg = p.fg_alt,
            bg = p.bg_alt,
        },

        NeoTreeWinSeparator = {
            fg = p.crimsoin,
            bg = p.bg_alt,
        },

        NeoTreeSignColumn = {
            bg = p.bg_alt,
        },

        -- Directories
        NeoTreeRootName = {
            fg   = p.armor_red,
            bold = true,
        },

        NeoTreeDirectoryName = {
            fg = p.crystal,
        },

        NeoTreeExpander = {
            fg = p.gold,
        },

        NeoTreeIndentMarker = {
            fg = p.subtle,
        },

        -- Files
        NeoTreeFileName = {
            fg = p.fg,
        },

        NeoTreeFileNameOpened = {
            fg   = p.crystal_light,
            bold = true,
        },

        NeoTreeFileIcon = {
            fg = p.crystal,
        },

        NeoTreeModified = {
            fg = p.gold,
        },

        NeoTreeSymbolicLinkTarget = {
            fg = p.crystal_light,
        },

        -- Selection
        NeoTreeCursorLine = {
            bg = p.surface_light,
        },

        NeoTreeSelected = {
            fg   = p.saber,
            bg   = p.surface_light,
            bold = true,
        },

        -- Secondaryelements
        NeoTreeDimText = {
            fg = p.muted,
        },

        NeoTreeDotfile = {
            fg = p.muted,
        },

        NeoTreeIgnored = {
            fg = p.subtle,
        },

        NeoTreeMessage = {
            fg   = p.muted,
            bold = true,
        },

        NeoTreeFilterTerm = {
            fg   = p.saber,
            bold = true,
        },

        -- Git status
        NeoTreeGitAdded = {
            fg = p.saber,
        },

        NeoTreeGitModified = {
            fg = p.gold,
        },

        NeoTreeGitDeleted = {
            fg = p.error,
        },

        NeoTreeGitUntracked = {
            fg = p.saber_dim,
        },

        NeoTreeGitIgnored = {
            fg = p.muted,
        },

        NeoTreeGitConflict = {
            fg   = p.error,
            bold = true,
        },

        NeoTreeGitRenamed = {
            fg = p.crystal_light,
        },

        NeoTreeGitStaged = {
            fg = p.saber,
        },

        NeoTreeGitUnstaged = {
            fg = p.gold,
        },

        -- Floating windows
        NeoTreeFloatNormal = {
            fg = p.fg,
            bg = p.bg_alt,
        },

        NeoTreeFloatBorder = {
            fg = p.crimson,
            bg = p.bg_alt,
        },

        NeoTreeFloatTitle = {
            fg   = p.bg,
            bg   = p.zero_red,
            bold = true,
        },

        -- Tabs
        NeoTreeTabActive = {
            fg   = p.saber,
            bg   = p.surface_light,
            bold = true,
        },

        NeoTreeTabInactive = {
            fg = p.muted,
            bg = p.bg_alt,
        },

        NeoTreeTabSeparatorActive = {
            fg = p.crimson,
            bg = p.surface_light,
        },

        NeoTreeTabSeparatorInactive = {
            fg = p.subtle,
            bg = p.bg_alt,
        },
    }

    for name, opts in pairs(groups) do
        vim.api.nvim_set_hl(0, name, opts)
    end
end

return M

