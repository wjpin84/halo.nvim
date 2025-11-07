local M = {}

function M.get(colors, config)
	local inactive_bg = config.transparent_background and "NONE" or colors.bg_dark

	return {
		-- Mini.animate
		MiniAnimateCursor = { reverse = true, nocombine = true },
		MiniAnimateNormalFloat = { link = "NormalFloat" },

		-- Mini.clue
		MiniClueBorder = { link = "FloatBorder" },
		MiniClueDescGroup = { fg = colors.yellow },
		MiniClueDescSingle = { link = "NormalFloat" },
		MiniClueNextKey = { fg = colors.blue },
		MiniClueNextKeyWithPostkeys = { fg = colors.red },
		MiniClueSeparator = { fg = colors.cyan },
		MiniClueTitle = { link = "FloatTitle" },

		-- Mini.completion
		MiniCompletionActiveParameter = { underline = true },

		-- Mini.cursorword
		MiniCursorword = { underline = true },
		MiniCursorwordCurrent = { underline = true },

		-- Mini.deps
		MiniDepsChangeAdded = { link = "diffAdded" },
		MiniDepsChangeRemoved = { link = "diffRemoved" },
		MiniDepsHint = { link = "DiagnosticHint" },
		MiniDepsInfo = { link = "DiagnosticInfo" },
		MiniDepsMsgBreaking = { fg = colors.yellow },
		MiniDepsPlaceholder = { link = "Comment" },
		MiniDepsTitle = { link = "Title" },
		MiniDepsTitleError = { bg = colors.red, fg = colors.bg },
		MiniDepsTitleSame = { link = "DiffText" },
		MiniDepsTitleUpdate = { bg = colors.green, fg = colors.bg },

		-- Mini.diff
		MiniDiffSignAdd = { fg = colors.green },
		MiniDiffSignChange = { fg = colors.yellow },
		MiniDiffSignDelete = { fg = colors.red },
		MiniDiffOverAdd = { link = "DiffAdd" },
		MiniDiffOverChange = { link = "DiffText" },
		MiniDiffOverContext = { link = "DiffChange" },
		MiniDiffOverDelete = { link = "DiffDelete" },

		-- Mini.files
		MiniFilesBorder = { link = "FloatBorder" },
		MiniFilesBorderModified = { fg = colors.yellow },
		MiniFilesCursorLine = { link = "CursorLine" },
		MiniFilesDirectory = { link = "Directory" },
		MiniFilesFile = { fg = colors.fg },
		MiniFilesNormal = { link = "NormalFloat" },
		MiniFilesTitle = { link = "FloatTitle" },
		MiniFilesTitleFocused = { fg = colors.purple, bg = colors.bg_float, bold = true },

		-- Mini.hipatterns
		MiniHipatternsFixme = { fg = colors.bg, bg = colors.red, bold = true },
		MiniHipatternsHack = { fg = colors.bg, bg = colors.yellow, bold = true },
		MiniHipatternsNote = { fg = colors.bg, bg = colors.blue, bold = true },
		MiniHipatternsTodo = { fg = colors.bg, bg = colors.cyan, bold = true },

		-- Mini.icons
		MiniIconsAzure = { fg = colors.blue },
		MiniIconsBlue = { fg = colors.blue },
		MiniIconsCyan = { fg = colors.cyan },
		MiniIconsGreen = { fg = colors.green },
		MiniIconsGrey = { fg = colors.comment },
		MiniIconsOrange = { fg = colors.orange },
		MiniIconsPurple = { fg = colors.purple },
		MiniIconsRed = { fg = colors.red },
		MiniIconsYellow = { fg = colors.yellow },

		-- Mini.indentscope
		MiniIndentscopeSymbol = { fg = colors.border },

		-- Mini.jump
		MiniJump = { fg = colors.bg, bg = colors.purple },

		-- Mini.jump2d
		MiniJump2dDim = { fg = colors.comment },
		MiniJump2dSpot = { bg = colors.bg, fg = colors.orange, bold = true, underline = true },
		MiniJump2dSpotAhead = { bg = colors.bg_dark, fg = colors.cyan },
		MiniJump2dSpotUnique = { bg = colors.bg, fg = colors.blue, bold = true },

		-- Mini.map
		MiniMapNormal = { link = "NormalFloat" },
		MiniMapSymbolCount = { link = "Special" },
		MiniMapSymbolLine = { link = "Title" },
		MiniMapSymbolView = { link = "Delimiter" },

		-- Mini.notify
		MiniNotifyBorder = { link = "FloatBorder" },
		MiniNotifyNormal = { link = "NormalFloat" },
		MiniNotifyTitle = { link = "FloatTitle" },

		-- Mini.operators
		MiniOperatorsExchangeFrom = { link = "IncSearch" },

		-- Mini.pick
		MiniPickBorder = { link = "FloatBorder" },
		MiniPickBorderBusy = { fg = colors.yellow },
		MiniPickBorderText = { fg = colors.purple, bg = colors.bg_float },
		MiniPickIconDirectory = { link = "Directory" },
		MiniPickIconFile = { link = "MiniPickNormal" },
		MiniPickHeader = { fg = colors.blue },
		MiniPickMatchCurrent = { fg = colors.orange, bg = colors.bg_highlight, bold = true },
		MiniPickMatchMarked = { link = "Visual" },
		MiniPickMatchRanges = { fg = colors.blue },
		MiniPickNormal = { link = "NormalFloat" },
		MiniPickPreviewLine = { link = "CursorLine" },
		MiniPickPreviewRegion = { link = "IncSearch" },
		MiniPickPrompt = { fg = colors.fg, bg = colors.bg_float },
		MiniPickPromptCaret = { fg = colors.orange, bg = colors.bg_float },
		MiniPickPromptPrefix = { fg = colors.orange, bg = colors.bg_float },

		-- Mini.starter (dashboard)
		MiniStarterCurrent = {},
		MiniStarterFooter = { fg = colors.yellow, italic = true },
		MiniStarterHeader = { fg = colors.blue },
		MiniStarterInactive = { fg = colors.comment, italic = true },
		MiniStarterItem = { fg = colors.fg },
		MiniStarterItemBullet = { fg = colors.blue },
		MiniStarterItemPrefix = { fg = colors.purple },
		MiniStarterSection = { fg = colors.orange },
		MiniStarterQuery = { fg = colors.green },

		-- Mini.statusline
		MiniStatuslineDevinfo = { fg = colors.fg_dark, bg = colors.bg_highlight },
		MiniStatuslineFileinfo = { fg = colors.fg_dark, bg = colors.bg_highlight },
		MiniStatuslineFilename = { fg = colors.fg, bg = colors.bg },
		MiniStatuslineInactive = { fg = colors.blue, bg = inactive_bg },
		MiniStatuslineModeCommand = { fg = colors.bg, bg = colors.orange, bold = true },
		MiniStatuslineModeInsert = { fg = colors.bg, bg = colors.green, bold = true },
		MiniStatuslineModeNormal = { fg = colors.bg, bg = colors.blue, bold = true },
		MiniStatuslineModeOther = { fg = colors.bg, bg = colors.cyan, bold = true },
		MiniStatuslineModeReplace = { fg = colors.bg, bg = colors.red, bold = true },
		MiniStatuslineModeVisual = { fg = colors.bg, bg = colors.purple, bold = true },

		-- Mini.surround
		MiniSurround = { bg = colors.purple, fg = colors.bg },

		-- Mini.tabline
		MiniTablineCurrent = { fg = colors.fg, bg = colors.bg, sp = colors.red, bold = true, italic = true, underline = true },
		MiniTablineFill = { bg = inactive_bg },
		MiniTablineHidden = { fg = colors.fg, bg = inactive_bg },
		MiniTablineModifiedCurrent = { fg = colors.red, bold = true, italic = true },
		MiniTablineModifiedHidden = { fg = colors.red },
		MiniTablineModifiedVisible = { fg = colors.red },
		MiniTablineTabpagesection = { fg = colors.comment, bg = colors.bg },
		MiniTablineVisible = {},

		-- Mini.test
		MiniTestEmphasis = { bold = true },
		MiniTestFail = { fg = colors.red, bold = true },
		MiniTestPass = { fg = colors.green, bold = true },

		-- Mini.trailspace
		MiniTrailspace = { bg = colors.red },
	}
end

return M
