vim.cmd("hi clear")

vim.o.background = "dark"
vim.g.colors_name = "vespro"

local palette = {
    -- neutrals
    black = "#000000",
    surface = "#161616",
    surfaceHi = "#262626",
    gray = "#A0A0A0",
    darkGray = "#505050",
    lightGray = "#E0E2EA",
    white = "#FFFFFF",
    red = "#FF8080",

    -- accents
    peach = "#FFC799",
    peachMid = "#66503D",
    peachDark = "#403226",
    mint = "#99FFE4",
    mintMid = "#5C9989",
    mintDark = "#264039",
    redDark = "#402020",
}

local groups = {
    -- editor
    Normal = { fg = palette.white, bg = palette.black },
    NormalFloat = { bg = palette.surface },
    FloatBorder = { fg = palette.darkGray },
    FloatTitle = { fg = palette.white },

    -- cursor, lines & columns
    CursorLine = { bg = palette.surface },
    CursorLineNr = { fg = palette.white, bold = true },
    LineNr = { fg = palette.darkGray },
    SignColumn = { bg = palette.black },
    ColorColumn = { bg = palette.surface },
    Folded = { fg = palette.gray, bg = palette.surface, italic = true },

    -- invisible characters
    NonText = { fg = palette.surface },
    Whitespace = { fg = palette.surface },
    EndOfBuffer = { fg = palette.surface },

    -- splits & statusline
    WinSeparator = { fg = palette.darkGray },
    StatusLine = { bg = palette.surface },
    StatusLineNC = { bg = palette.black },

    -- popup menu
    Pmenu = { bg = palette.surface },
    PmenuSel = { bg = palette.mint, fg = palette.black, bold = true },
    PmenuSbar = { bg = palette.surface },
    PmenuThumb = { bg = palette.mintMid },

    -- selection & search
    Visual = { bg = palette.darkGray },
    VisualNOS = { link = "Visual" },
    Search = { fg = palette.black, bg = palette.lightGray },
    CurSearch = { fg = palette.black, bg = palette.peach },
    IncSearch = { link = "CurSearch" },
    Substitute = { link = "CurSearch" },
    MatchParen = { fg = palette.peach },
    QuickFixLine = { bg = palette.surfaceHi },

    -- misc ui
    Directory = { fg = palette.peach },
    Title = { fg = palette.peach },

    -- messages
    ErrorMsg = { fg = palette.red },
    WarningMsg = { fg = palette.peach },
    MoreMsg = { fg = palette.mint },
    Question = { fg = palette.mint },

    -- spelling
    SpellBad = { undercurl = true, sp = palette.red },
    SpellCap = { undercurl = true, sp = palette.peach },
    SpellLocal = { underdotted = true, sp = palette.mint },
    SpellRare = { underdotted = true, sp = palette.gray },

    -- diff & git
    DiffAdd = { bg = palette.mintDark },
    DiffChange = { bg = palette.peachDark },
    DiffDelete = { fg = palette.redDark, bg = palette.redDark },
    DiffText = { bg = palette.peachMid, bold = true },
    Added = { fg = palette.mint },
    Changed = { fg = palette.peach },
    Removed = { fg = palette.red },

    -- syntax
    Comment = { fg = palette.gray, italic = true },

    Constant = { fg = palette.white },
    String = { fg = palette.mint },
    Character = { link = "String" },
    Number = { link = "Constant" },
    Boolean = { link = "Constant" },

    Identifier = { fg = palette.lightGray },
    Function = { fg = palette.peach, italic = true },

    Statement = { link = "Keyword" },
    Conditional = { link = "Keyword" },
    Keyword = { fg = palette.gray },
    Operator = { fg = palette.gray },
    Exception = { link = "Keyword" },

    PreProc = { link = "Operator" },

    Type = { fg = palette.peach },

    Special = { link = "Operator" },
    SpecialChar = { link = "Operator" },
    Tag = { fg = palette.lightGray },
    Delimiter = { link = "Operator" },

    Underlined = { link = "String" },
    Error = { fg = palette.red },
    Todo = { fg = palette.peach, bold = true },

    -- diagnostics
    DiagnosticError = { fg = palette.red },
    DiagnosticWarn = { fg = palette.peach },
    DiagnosticInfo = { fg = palette.mint },
    DiagnosticHint = { fg = palette.gray },

    DiagnosticUnderlineError = { undercurl = true, sp = palette.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = palette.peach },
    DiagnosticUnderlineInfo = { underdotted = true, sp = palette.mint },
    DiagnosticUnderlineHint = { underdotted = true, sp = palette.gray },

    DiagnosticVirtualTextError = { fg = palette.red, bg = palette.redDark },
    DiagnosticVirtualTextWarn = { fg = palette.peach, bg = palette.peachDark },
    DiagnosticVirtualTextInfo = { fg = palette.mint, bg = palette.mintDark },
    DiagnosticVirtualTextHint = { fg = palette.gray, bg = palette.surface },

    DiagnosticUnnecessary = { fg = palette.darkGray, italic = true },
    DiagnosticDeprecated = { strikethrough = true },

    -- lsp
    LspReferenceText = { bg = palette.surfaceHi },
    LspReferenceRead = { bg = palette.surfaceHi },
    LspReferenceWrite = { bg = palette.surfaceHi, underline = true, sp = palette.peach },
    LspInlayHint = { fg = palette.darkGray, italic = true },
    LspSignatureActiveParameter = { fg = palette.peach, bold = true, underline = true },

    -- tree-sitter
    ["@variable"] = { fg = palette.lightGray },
    ["@variable.builtin"] = { fg = palette.lightGray, italic = true, bold = true },
    ["@variable.parameter"] = { fg = palette.lightGray, italic = true },

    ["@variable.member.lua"] = { fg = palette.lightGray, italic = true },

    ["@tag"] = { fg = palette.peach },
    ["@tag.attribute"] = { fg = palette.lightGray, italic = true },
    ["@tag.delimiter"] = { fg = palette.gray },

    ["@lsp.typemod.variable.global"] = { fg = palette.white },
    ["@lsp.type.namespace"] = { fg = palette.lightGray },
}

for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
end
