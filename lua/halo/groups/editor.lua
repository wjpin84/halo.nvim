local M = {}
local utils = require("halo.utils")

function M.get(colors, config)
	local theme = {}

	-- Editor UI
	theme.Normal = { fg = colors.text, bg = config.transparent_background and "NONE" or colors.base }
	theme.NormalFloat = { fg = colors.text, bg = colors.surface0 }
	theme.NormalNC = config.dim_inactive.enabled
			and { fg = colors.text, bg = utils.darken(colors.base, config.dim_inactive.percentage) }
		or theme.Normal

	-- Line numbers
	theme.LineNr = { fg = colors.overlay0 }
	theme.CursorLineNr = { fg = colors.mauve, bold = not config.no_bold }
	theme.CursorLine = { bg = colors.surface0 }
	theme.CursorColumn = { bg = colors.surface0 }

	-- Cursor
	theme.Cursor = { fg = colors.base, bg = colors.text }
	theme.lCursor = { fg = colors.base, bg = colors.text }
	theme.CursorIM = { fg = colors.base, bg = colors.text }
	theme.TermCursor = { fg = colors.base, bg = colors.text }
	theme.TermCursorNC = { fg = colors.base, bg = colors.overlay0 }

	-- Columns
	theme.ColorColumn = { bg = colors.surface0 }
	theme.SignColumn = { fg = colors.overlay0, bg = config.transparent_background and "NONE" or colors.base }
	theme.Folded = { fg = colors.overlay1, bg = colors.surface0 }
	theme.FoldColumn = { fg = colors.overlay0, bg = config.transparent_background and "NONE" or colors.base }

	-- Windows
	theme.VertSplit = { fg = colors.surface2 }
	theme.WinSeparator = { fg = colors.overlay2 }
	theme.FloatBorder = { fg = colors.overlay2, bg = colors.mantle }
	theme.FloatTitle = { fg = colors.overlay2, bg = colors.mantle, bold = not config.no_bold }

	-- Statusline
	theme.StatusLine = { fg = colors.text, bg = colors.mantle }
	theme.StatusLineNC = { fg = colors.overlay0, bg = colors.surface0 }

	-- Tabline
	theme.TabLine = { fg = colors.overlay0, bg = colors.surface0 }
	theme.TabLineFill = { bg = colors.mantle }
	theme.TabLineSel = { fg = colors.green, bg = colors.surface1, bold = not config.no_bold }

	-- Popup menu
	theme.Pmenu = { fg = colors.text, bg = colors.surface0 }
	theme.PmenuSel = { fg = colors.base, bg = colors.green, bold = not config.no_bold }
	theme.PmenuSbar = { bg = colors.surface1 }
	theme.PmenuThumb = { bg = colors.overlay0 }

	-- Search
	theme.Search = { fg = colors.base, bg = colors.yellow }
	theme.IncSearch = { fg = colors.base, bg = colors.orange }
	theme.CurSearch = { fg = colors.base, bg = colors.orange }
	theme.Substitute = { fg = colors.base, bg = colors.red }

	-- Visual selection
	theme.Visual = { bg = colors.surface1, bold = not config.no_bold }
	theme.VisualNOS = { bg = colors.surface1, bold = not config.no_bold }

	-- Messages
	theme.ModeMsg = { fg = colors.blue, bold = not config.no_bold }
	theme.MoreMsg = { fg = colors.blue, bold = not config.no_bold }
	theme.Question = { fg = colors.blue }
	theme.ErrorMsg = { fg = colors.red, bold = not config.no_bold }
	theme.WarningMsg = { fg = colors.yellow, bold = not config.no_bold }

	-- Diff
	theme.DiffAdd = { bg = utils.blend(colors.green, colors.base, 0.15) }
	theme.DiffChange = { bg = utils.blend(colors.yellow, colors.base, 0.15) }
	theme.DiffDelete = { fg = colors.red, bg = utils.blend(colors.red, colors.base, 0.15) }
	theme.DiffText = { bg = utils.blend(colors.yellow, colors.base, 0.25), bold = not config.no_bold }

	-- Spell
	theme.SpellBad = { sp = colors.red, undercurl = true }
	theme.SpellCap = { sp = colors.yellow, undercurl = true }
	theme.SpellLocal = { sp = colors.blue, undercurl = true }
	theme.SpellRare = { sp = colors.green, undercurl = true }

	-- Directory
	theme.Directory = { fg = colors.blue }

	-- Misc
	theme.Title = { fg = colors.blue, bold = not config.no_bold }
	theme.Conceal = { fg = colors.overlay0 }
	theme.NonText = { fg = colors.overlay0 }
	theme.SpecialKey = { fg = colors.overlay0 }
	theme.Whitespace = { fg = colors.surface1 }
	theme.MatchParen = { fg = colors.peach, bg = colors.surface1, bold = not config.no_bold }

	-- Quickfix and loclist
	theme.QuickFixLine = { bg = colors.surface1, bold = not config.no_bold }
	theme.qfLineNr = { fg = colors.yellow }
	theme.qfFileName = { fg = colors.blue }

	-- Wildmenu
	theme.WildMenu = { fg = colors.base, bg = colors.blue, bold = not config.no_bold }

	-- Debug
	theme.debugPC = { bg = colors.surface1 }
	theme.debugBreakpoint = { fg = colors.red, bg = utils.blend(colors.red, colors.base, 0.1) }

	return theme
end

return M
