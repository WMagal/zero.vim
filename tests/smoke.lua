vim.cmd.colorscheme("zero")

assert(vim.g.colors_name == "zero", "zero.nvim was not loaded")

local palette = require("zero.palette").colors

assert(palette.bg ~= nil, "palette.bg is missing")
assert(palette.fg ~= nil, "palette.fg is missing")
assert(palette.zero_red ~= nil, "palette.zero_red is missing")
assert(palette.saber ~=nil, "palette.saber is missing")

local normal = vim.api.nvim_get_hl(0, {
    name = "Normal",
    link = false,
})

assert(normal.fg ~= nil, "Normal foreground was not defined")
assert(normal.bg ~= nil, "Normal background was not defined")

local function assert_highlight(group)
    local hl = vim.api.nvim_get_hl(0, {
        name = group,
        link = false,
    })

    assert(
        type(hl) == "table",
        group .. " did not return a highlight table"
    )

    assert(
        next(hl) ~= nil, 
        group .. " highlight is missing"
    )
end

    assert_highlight("DiagnosticError")
assert_highlight("DiagnosticWarn")
assert_highlight("DiagnosticUnderlineError")

assert_highlight("@lsp.type.function")
assert_highlight("@lsp.type.parameter")

assert_highlight("LspSignatureActiveParameter")

local function assert_fg(group, hex)
    local hl = vim.api.nvim_get_hl(0, {
        name = group,
        link = false,
    })


    local expected = tonumber(hex:sub(2), 16)

    assert(
        hl.fg == expected,
        group .. " has an unexpected foreground color"
    )
end

assert_fg("GitSignsAdd", palette.saber)
assert_fg("GitSignsChange", palette.gold)
assert_fg("GitSignsDelete", palette.error)
assert_fg("GitSignsUntracked", palette.saber_dim)

-- Telescope
assert_highlight("TelescopeNormal")
assert_highlight("TelescopePromptNormal")
assert_highlight("TelescopeResultsNormal")
assert_highlight("TelescopePreviewNormal")

assert_fg("TelescopePromptBorder", palette.zero_red)
assert_fg("TelescopePromptPrefix", palette.saber)
assert_fg("TelescopeSelectionCaret", palette.saber)
assert_fg("TelescopeMatching", palette.saber_glow)
assert_fg("TelescopePreviewTitle", palette.bg)

-- Blink.cmp
assert_highlight("BlinkCmpMenuBorder", palette.crimson)
assert_highlight("BlinkCmpDoc")
assert_highlight("BlinkCmpSignatureHelp")

assert_fg("BlinkCmpMenuBorder", palette.crimson)
assert_fg("BlinkCmpLabelMatch", palette.saber_glow)
assert_fg("BlinkCmpKindFunction", palette.crystal)
assert_fg("BlinkCmpKindKeyword", palette.armor_red)
assert_fg("BlinkCmpKindSnippet", palette.saber)
assert_fg("BlinkCmpSignatureHelpActiveParameter", palette.saber)

-- Neo-tree
assert_highlight("NeoTreeNormal")
assert_highlight("NeoTreeCursorLine")
assert_highlight("NeoTreeDirectoryName")
assert_highlight("NeoTreeRootName")

assert_fg("NeoTreeRootName", palette.armor_red)
assert_fg("NeoTreeDirectoryName", palette.crystal)
assert_fg("NeoTreeFileNameOpened", palette.crystal_light)

assert_fg("NeoTreeGitAdded", palette.saber)
assert_fg("NeoTreeGitModified", palette.gold)
assert_fg("NeoTreeGitDeleted", palette.error)
assert_fg("NeoTreeGitUntracked", palette.saber_dim)

local icons = require("zero.icons")

assert(
    vim.fn.char2nr(icons.neotree.icon.folder_closed) == 0xE5FF,
    "Invalid closed folder icon"
)

assert(
    vim.fn.char2nr(icons.neotree.icon.folder_open) == 0xE5FE,
    "Invalid open folder icon"
)

assert(
    vim.fn.char2nr(icons.devicons.lua.icon) == 0xE620,
    "Invalid Lua icon"
)

assert(
    icons.devicons.cpp.color == palette.armor_red,
    "Invalid C++ icon color"
)

assert(
    icons.devicons.md.color == palette.saber,
    "Invalid Markdown icon color"
)

-- Lualine
local lualine_theme = require("lualine.themes.zero")

assert(
    lualine_theme.normal.a.bg == palette.armor_red,
    "Invalid Lualine normal mode code"
)

assert(
    lualine_theme.visual.a.bg == palette.crystal,
    "Invalid Lualine insert mode color"
)

assert(
    lualine_theme.command.a.bg == palette.gold,
    "Invalid Lualine command mode color"
)

assert(
    lualine_theme.replace.a.bg == palette.error,
    "Invalid Lualine replace mode color"
)

assert(
    lualine_theme.normal.a.gui == "bold",
    "Invalide Lualine text style"
)

print("zero.nvim smoke test: OK\n")

