local M = {}

function M.get(colors, _)
	return {
		-- Cmdline
		NoiceCmdline = { fg = colors.fg },
		NoiceCmdlineIcon = { fg = colors.blue },
		NoiceCmdlineIconSearch = { fg = colors.yellow },
		NoiceCmdlinePopupBorder = { fg = colors.cyan },
		NoiceCmdlinePopupBorderSearch = { fg = colors.yellow },

		-- Confirm dialog
		NoiceConfirmBorder = { fg = colors.blue },

		-- Mini (notifications)
		NoiceMini = { fg = colors.fg_dark },

		-- Progress indicators
		NoiceFormatProgressDone = { bg = colors.bg_highlight, fg = colors.fg_dark },
		NoiceFormatProgressTodo = { bg = colors.bg_dark, fg = colors.fg_dark },

		-- LSP related
		NoiceLspProgressClient = { fg = colors.cyan },
		NoiceLspProgressSpinner = { fg = colors.blue },
		NoiceLspProgressTitle = { fg = colors.fg },
	}
end

return M
