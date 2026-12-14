-- Neutral greyscale colorscheme matching the rest of the system.
-- Background is transparent so the terminal shows through; edit the palette
-- below to retheme.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "grey"

local c = {
	bg = "#0e0f10",
	surface = "#151719",
	surface_alt = "#1b1d20",
	subtle = "#222427",
	border = "#34373c",
	fg = "#e6e7e9",
	white = "#ffffff",
	muted = "#9aa0a6",
	dim = "#7d838a",
	accent = "#8b939b",
	accent_bright = "#b8bdc2",
	selection = "#2f3338",
	error = "#d16a6a",
	warning = "#e5c07b",
	success = "#9ec27f",
	info = "#7dc4c7",
	blue = "#82aaff",
	cyan = "#7dc4c7",
	green = "#9ec27f",
	yellow = "#e5c07b",
	orange = "#e5a970",
	red = "#d16a6a",
	purple = "#c49bd4",
	pink = "#d68fb8",
	teal = "#63b3b8",
}

local function hi(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Editor UI
hi("Normal", { fg = c.fg, bg = "NONE" })
hi("NormalNC", { fg = c.fg, bg = "NONE" })
hi("NormalFloat", { fg = c.fg, bg = c.surface })
hi("FloatBorder", { fg = c.border, bg = c.surface })
hi("FloatTitle", { fg = c.accent_bright, bg = c.surface, bold = true })
hi("FloatFooter", { fg = c.muted, bg = c.surface })
hi("WinSeparator", { fg = c.border, bg = "NONE" })
hi("VertSplit", { fg = c.border, bg = "NONE" })
hi("Cursor", { fg = c.bg, bg = c.accent })
hi("lCursor", { fg = c.bg, bg = c.accent })
hi("CursorIM", { fg = c.bg, bg = c.accent })
hi("TermCursor", { fg = c.bg, bg = c.accent })
hi("CursorLine", { bg = c.surface })
hi("CursorColumn", { bg = c.surface })
hi("ColorColumn", { bg = c.surface })
hi("CursorLineNr", { fg = c.white, bold = true })
hi("LineNr", { fg = c.white })
hi("LineNrAbove", { fg = c.white })
hi("LineNrBelow", { fg = c.white })
hi("SignColumn", { fg = c.white, bg = "NONE" })
hi("FoldColumn", { fg = c.white, bg = "NONE" })
hi("Folded", { fg = c.muted, bg = c.surface_alt })
hi("Visual", { bg = c.selection })
hi("VisualNOS", { bg = c.selection })
hi("Search", { fg = c.bg, bg = c.accent })
hi("IncSearch", { fg = c.bg, bg = c.accent_bright })
hi("CurSearch", { fg = c.bg, bg = c.accent_bright })
hi("MatchParen", { fg = c.accent_bright, bold = true, underline = true })
hi("NonText", { fg = c.border })
hi("Whitespace", { fg = c.border })
hi("EndOfBuffer", { fg = c.bg })
hi("Conceal", { fg = c.muted })
hi("Directory", { fg = c.accent_bright, bold = true })
hi("Title", { fg = c.accent_bright, bold = true })
hi("ErrorMsg", { fg = c.error, bold = true })
hi("WarningMsg", { fg = c.warning })
hi("MoreMsg", { fg = c.accent_bright })
hi("ModeMsg", { fg = c.fg, bold = true })
hi("MsgArea", { fg = c.fg, bg = "NONE" })
hi("Question", { fg = c.accent_bright })
hi("QuickFixLine", { bg = c.surface_alt })
hi("WildMenu", { fg = c.bg, bg = c.accent })
hi("StatusLine", { fg = c.fg, bg = c.surface_alt })
hi("StatusLineNC", { fg = c.muted, bg = c.surface })
hi("WinBar", { fg = c.fg, bg = "NONE", bold = true })
hi("WinBarNC", { fg = c.muted, bg = "NONE" })
hi("TabLine", { fg = c.muted, bg = c.surface })
hi("TabLineFill", { fg = c.muted, bg = c.surface })
hi("TabLineSel", { fg = c.fg, bg = c.surface_alt, bold = true })
hi("Pmenu", { fg = c.fg, bg = c.surface })
hi("PmenuSel", { fg = c.bg, bg = c.accent, bold = true })
hi("PmenuSbar", { bg = c.surface_alt })
hi("PmenuThumb", { bg = c.border })
hi("PmenuMatch", { fg = c.accent_bright, bold = true })
hi("PmenuMatchSel", { fg = c.bg, bold = true })
hi("ComplMatchIns", { fg = c.accent_bright })
hi("SpellBad", { sp = c.error, undercurl = true })
hi("SpellCap", { sp = c.warning, undercurl = true })
hi("SpellLocal", { sp = c.info, undercurl = true })
hi("SpellRare", { sp = c.accent, undercurl = true })

-- Diff
hi("DiffAdd", { bg = "#1a211d" })
hi("DiffChange", { bg = c.surface_alt })
hi("DiffDelete", { bg = "#2a1c1c" })
hi("DiffText", { bg = c.border })
hi("Added", { fg = c.success })
hi("Changed", { fg = c.accent_bright })
hi("Removed", { fg = c.error })

-- Diagnostics
hi("DiagnosticError", { fg = c.error })
hi("DiagnosticWarn", { fg = c.warning })
hi("DiagnosticInfo", { fg = c.info })
hi("DiagnosticHint", { fg = c.accent })
hi("DiagnosticOk", { fg = c.success })
hi("DiagnosticVirtualTextError", { fg = c.error, bg = c.surface })
hi("DiagnosticVirtualTextWarn", { fg = c.warning, bg = c.surface })
hi("DiagnosticVirtualTextInfo", { fg = c.info, bg = c.surface })
hi("DiagnosticVirtualTextHint", { fg = c.accent, bg = c.surface })
hi("DiagnosticUnderlineError", { sp = c.error, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = c.warning, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = c.info, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = c.accent, undercurl = true })
hi("DiagnosticFloatingError", { fg = c.error, bg = c.surface })
hi("DiagnosticFloatingWarn", { fg = c.warning, bg = c.surface })
hi("DiagnosticFloatingInfo", { fg = c.info, bg = c.surface })
hi("DiagnosticFloatingHint", { fg = c.accent, bg = c.surface })

-- Legacy syntax groups
hi("Comment", { fg = c.dim, italic = true })
hi("Constant", { fg = c.yellow })
hi("String", { fg = c.green })
hi("Character", { fg = c.green })
hi("Number", { fg = c.orange })
hi("Boolean", { fg = c.orange })
hi("Float", { fg = c.orange })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.blue, bold = true })
hi("Statement", { fg = c.purple })
hi("Conditional", { fg = c.purple })
hi("Repeat", { fg = c.purple })
hi("Label", { fg = c.pink })
hi("Operator", { fg = c.cyan })
hi("Keyword", { fg = c.purple, bold = true })
hi("Exception", { fg = c.red })
hi("PreProc", { fg = c.pink })
hi("Include", { fg = c.pink })
hi("Define", { fg = c.pink })
hi("PreCondit", { fg = c.pink })
hi("Macro", { fg = c.pink })
hi("Type", { fg = c.cyan })
hi("StorageClass", { fg = c.purple })
hi("Structure", { fg = c.cyan })
hi("Typedef", { fg = c.cyan })
hi("Special", { fg = c.teal })
hi("SpecialChar", { fg = c.orange })
hi("Tag", { fg = c.red })
hi("Delimiter", { fg = c.muted })
hi("SpecialComment", { fg = c.dim, italic = true })
hi("Debug", { fg = c.red })
hi("Underlined", { fg = c.blue, underline = true })
hi("Ignore", { fg = c.dim })
hi("Error", { fg = c.red })
hi("Todo", { fg = c.bg, bg = c.yellow, bold = true })

-- Treesitter
local ts = {
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.red },
	["@variable.parameter"] = { fg = c.fg },
	["@variable.member"] = { fg = c.blue },
	["@constant"] = { fg = c.yellow },
	["@constant.builtin"] = { fg = c.orange },
	["@constant.macro"] = { fg = c.pink },
	["@module"] = { fg = c.cyan },
	["@label"] = { fg = c.pink },
	["@keyword"] = { fg = c.purple, bold = true },
	["@keyword.function"] = { fg = c.purple, bold = true },
	["@keyword.operator"] = { fg = c.cyan },
	["@keyword.return"] = { fg = c.purple, bold = true },
	["@keyword.import"] = { fg = c.pink },
	["@function"] = { fg = c.blue, bold = true },
	["@function.builtin"] = { fg = c.cyan },
	["@function.call"] = { fg = c.blue },
	["@function.macro"] = { fg = c.pink },
	["@function.method"] = { fg = c.blue },
	["@function.method.call"] = { fg = c.blue },
	["@constructor"] = { fg = c.cyan },
	["@operator"] = { fg = c.cyan },
	["@property"] = { fg = c.blue },
	["@field"] = { fg = c.blue },
	["@type"] = { fg = c.cyan },
	["@type.builtin"] = { fg = c.teal },
	["@type.definition"] = { fg = c.cyan },
	["@attribute"] = { fg = c.pink },
	["@string"] = { fg = c.green },
	["@string.documentation"] = { fg = c.dim, italic = true },
	["@string.escape"] = { fg = c.orange },
	["@string.regexp"] = { fg = c.orange },
	["@string.special"] = { fg = c.yellow },
	["@character"] = { fg = c.green },
	["@character.special"] = { fg = c.orange },
	["@number"] = { fg = c.orange },
	["@number.float"] = { fg = c.orange },
	["@boolean"] = { fg = c.orange },
	["@comment"] = { fg = c.dim, italic = true },
	["@comment.documentation"] = { fg = c.dim, italic = true },
	["@comment.error"] = { fg = c.red, bold = true },
	["@comment.warning"] = { fg = c.yellow, bold = true },
	["@comment.todo"] = { fg = c.yellow, bold = true },
	["@punctuation"] = { fg = c.muted },
	["@punctuation.delimiter"] = { fg = c.muted },
	["@punctuation.bracket"] = { fg = c.muted },
	["@punctuation.special"] = { fg = c.pink },
	["@tag"] = { fg = c.red },
	["@tag.attribute"] = { fg = c.yellow },
	["@tag.delimiter"] = { fg = c.muted },
	["@markup.heading"] = { fg = c.blue, bold = true },
	["@markup.heading.1"] = { fg = c.blue, bold = true },
	["@markup.heading.2"] = { fg = c.cyan, bold = true },
	["@markup.heading.3"] = { fg = c.green, bold = true },
	["@markup.strong"] = { fg = c.fg, bold = true },
	["@markup.italic"] = { fg = c.purple, italic = true },
	["@markup.strikethrough"] = { fg = c.muted, strikethrough = true },
	["@markup.underline"] = { underline = true },
	["@markup.link"] = { fg = c.cyan, underline = true },
	["@markup.link.url"] = { fg = c.cyan, underline = true },
	["@markup.link.label"] = { fg = c.blue },
	["@markup.code"] = { fg = c.yellow, bg = c.surface_alt },
	["@markup.raw"] = { fg = c.yellow, bg = c.surface_alt },
	["@markup.raw.block"] = { fg = c.yellow, bg = c.surface_alt },
	["@markup.list"] = { fg = c.pink },
	["@markup.list.checked"] = { fg = c.green },
	["@markup.list.unchecked"] = { fg = c.muted },
	["@markup.quote"] = { fg = c.muted, italic = true },
	["@diff.plus"] = { fg = c.green },
	["@diff.minus"] = { fg = c.red },
	["@diff.delta"] = { fg = c.cyan },
}
for group, opts in pairs(ts) do
	hi(group, opts)
end

-- LSP semantic tokens
for _, kind in ipairs({ "type", "function", "method", "variable", "parameter", "property", "enum", "enumMember", "struct", "event", "operator", "typeParameter" }) do
	hi("@lsp.type." .. kind, { link = "@" .. kind })
end
hi("@lsp.type.macro", { link = "@function.macro" })
hi("@lsp.type.modifier", { link = "@keyword" })
hi("@lsp.type.namespace", { link = "@module" })
hi("@lsp.type.class", { link = "@type" })
hi("@lsp.type.interface", { link = "@type" })

-- Plugins
-- Bufferline
hi("BufferLineFill", { fg = c.muted, bg = c.surface })
hi("BufferLineBackground", { fg = c.muted, bg = c.surface })
hi("BufferLineBufferVisible", { fg = c.muted, bg = c.surface })
hi("BufferLineBufferSelected", { fg = c.fg, bg = c.surface_alt, bold = true })
hi("BufferLineTab", { fg = c.muted, bg = c.surface })
hi("BufferLineTabSelected", { fg = c.bg, bg = c.accent, bold = true })
hi("BufferLineTabSeparator", { fg = c.border, bg = c.surface })
hi("BufferLineSeparator", { fg = c.border, bg = c.surface })
hi("BufferLineSeparatorVisible", { fg = c.border, bg = c.surface })
hi("BufferLineSeparatorSelected", { fg = c.border, bg = c.surface_alt })
hi("BufferLineCloseButton", { fg = c.muted, bg = c.surface })
hi("BufferLineCloseButtonVisible", { fg = c.muted, bg = c.surface })
hi("BufferLineCloseButtonSelected", { fg = c.error, bg = c.surface_alt })
hi("BufferLineModified", { fg = c.accent_bright, bg = c.surface })
hi("BufferLineModifiedVisible", { fg = c.accent_bright, bg = c.surface })
hi("BufferLineModifiedSelected", { fg = c.accent_bright, bg = c.surface_alt })

-- Telescope
hi("TelescopeNormal", { fg = c.fg, bg = c.surface })
hi("TelescopeBorder", { fg = c.border, bg = c.surface })
hi("TelescopeTitle", { fg = c.accent_bright, bold = true })
hi("TelescopePromptTitle", { fg = c.accent_bright, bold = true })
hi("TelescopeResultsTitle", { fg = c.accent_bright, bold = true })
hi("TelescopePromptNormal", { fg = c.fg, bg = c.surface })
hi("TelescopePromptBorder", { fg = c.border, bg = c.surface })
hi("TelescopePromptPrefix", { fg = c.accent })
hi("TelescopeResultsNormal", { fg = c.fg, bg = c.surface })
hi("TelescopeResultsBorder", { fg = c.border, bg = c.surface })
hi("TelescopePreviewNormal", { fg = c.fg, bg = c.surface })
hi("TelescopePreviewBorder", { fg = c.border, bg = c.surface })
hi("TelescopeSelection", { fg = c.fg, bg = c.surface_alt })
hi("TelescopeSelectionCaret", { fg = c.accent_bright })
hi("TelescopeMatching", { fg = c.blue, bold = true })
hi("TelescopeMultiSelection", { fg = c.accent_bright })

-- Neo-tree
hi("NeoTreeNormal", { fg = c.fg, bg = c.surface })
hi("NeoTreeNormalNC", { fg = c.fg, bg = c.surface })
hi("NeoTreeEndOfBuffer", { fg = c.surface, bg = c.surface })
hi("NeoTreeCursorLine", { bg = c.surface_alt })
hi("NeoTreeDirectoryName", { fg = c.accent_bright })
hi("NeoTreeDirectoryIcon", { fg = c.muted })
hi("NeoTreeRootName", { fg = c.accent_bright, bold = true })
hi("NeoTreeFileName", { fg = c.fg })
hi("NeoTreeFileIcon", { fg = c.muted })
hi("NeoTreeIndentMarker", { fg = c.border })
hi("NeoTreeExpander", { fg = c.muted })
hi("NeoTreeDotfile", { fg = c.dim })
hi("NeoTreeHiddenByName", { fg = c.dim })
hi("NeoTreeGitModified", { fg = c.accent_bright })
hi("NeoTreeGitAdded", { fg = c.success })
hi("NeoTreeGitDeleted", { fg = c.error })
hi("NeoTreeGitUntracked", { fg = c.muted })

-- Noice
hi("NoiceCmdline", { fg = c.fg, bg = "NONE" })
hi("NoiceCmdlineIcon", { fg = c.accent })
hi("NoiceCmdlinePrompt", { fg = c.accent_bright, bold = true })
hi("NoiceCmdlinePopup", { fg = c.fg, bg = "NONE" })
hi("NoiceCmdlinePopupBorder", { fg = c.white, bg = "NONE" })
hi("NoiceCmdlinePopupTitle", { fg = c.accent_bright, bold = true })
hi("NoicePopup", { fg = c.fg, bg = c.surface })
hi("NoicePopupBorder", { fg = c.border, bg = c.surface })
hi("NoicePopupmenu", { fg = c.fg, bg = c.surface })
hi("NoicePopupmenuBorder", { fg = c.border, bg = c.surface })
hi("NoicePopupmenuSelected", { fg = c.bg, bg = c.accent })
hi("NoicePopupmenuMatch", { fg = c.accent_bright, bold = true })
hi("NoiceConfirm", { fg = c.fg, bg = c.surface })
hi("NoiceConfirmBorder", { fg = c.border, bg = c.surface })
hi("NoiceMini", { fg = c.fg, bg = c.surface })
hi("NoiceVirtualText", { fg = c.muted })

-- Which-key
hi("WhichKey", { fg = c.accent, bold = true })
hi("WhichKeyGroup", { fg = c.accent_bright })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeySeparator", { fg = c.border })
hi("WhichKeyFloat", { bg = c.surface })
hi("WhichKeyBorder", { fg = c.border, bg = c.surface })
hi("WhichKeyValue", { fg = c.muted })

-- Gitsigns
hi("GitSignsAdd", { fg = c.success })
hi("GitSignsChange", { fg = c.accent_bright })
hi("GitSignsDelete", { fg = c.error })
hi("GitSignsChangedelete", { fg = c.warning })
hi("GitSignsTopdelete", { fg = c.error })
hi("GitSignsUntracked", { fg = c.muted })
hi("GitSignsAddLn", { bg = "#1a211d" })
hi("GitSignsChangeLn", { bg = c.surface_alt })
hi("GitSignsDeleteLn", { bg = "#2a1c1c" })
hi("GitSignsAddInline", { bg = "#1a211d" })
hi("GitSignsChangeInline", { bg = c.surface_alt })
hi("GitSignsDeleteInline", { bg = "#2a1c1c" })

-- Blink completion
hi("BlinkCmpMenu", { fg = c.fg, bg = c.surface })
hi("BlinkCmpMenuBorder", { fg = c.border, bg = c.surface })
hi("BlinkCmpMenuSelection", { fg = c.fg, bg = c.surface_alt, bold = true })
hi("BlinkCmpScrollBarThumb", { bg = c.border })
hi("BlinkCmpScrollBarGutter", { bg = c.surface_alt })
hi("BlinkCmpLabel", { fg = c.fg })
hi("BlinkCmpLabelMatch", { fg = c.blue, bold = true })
hi("BlinkCmpLabelDetail", { fg = c.muted })
hi("BlinkCmpLabelDescription", { fg = c.muted })
hi("BlinkCmpKind", { fg = c.accent })
hi("BlinkCmpDoc", { fg = c.fg, bg = c.surface })
hi("BlinkCmpDocBorder", { fg = c.border, bg = c.surface })
hi("BlinkCmpDocSeparator", { fg = c.border })
hi("BlinkCmpSignatureHelp", { fg = c.fg, bg = c.surface })
hi("BlinkCmpSignatureHelpBorder", { fg = c.border, bg = c.surface })
hi("BlinkCmpSignatureHelpActiveParameter", { fg = c.accent_bright, bold = true })

-- Snacks dashboard/picker
hi("SnacksDashboardHeader", { fg = c.accent_bright, bold = true })
hi("SnacksDashboardIcon", { fg = c.muted })
hi("SnacksDashboardKey", { fg = c.accent_bright, bold = true })
hi("SnacksDashboardDesc", { fg = c.fg })
hi("SnacksDashboardTitle", { fg = c.accent_bright, bold = true })
hi("SnacksDashboardFooter", { fg = c.muted })
hi("SnacksDashboardSpecial", { fg = c.accent })
hi("SnacksPickerNormal", { fg = c.fg, bg = c.surface })
hi("SnacksPickerBorder", { fg = c.border, bg = c.surface })
hi("SnacksPickerTitle", { fg = c.accent_bright, bold = true })
hi("SnacksPickerMatch", { fg = c.blue, bold = true })
hi("SnacksPickerSelected", { fg = c.fg, bg = c.surface_alt })
