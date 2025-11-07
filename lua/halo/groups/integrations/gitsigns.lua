local M = {}

function M.get(colors, _)
	return {
		-- Signs
		GitSignsAdd = { fg = colors.green },
		GitSignsChange = { fg = colors.yellow },
		GitSignsDelete = { fg = colors.red },

		GitSignsAddNr = { fg = colors.green },
		GitSignsChangeNr = { fg = colors.yellow },
		GitSignsDeleteNr = { fg = colors.red },

		GitSignsAddLn = { bg = colors.bg_dark },
		GitSignsChangeLn = { bg = colors.bg_dark },
		GitSignsDeleteLn = { bg = colors.bg_dark },

		-- Inline
		GitSignsAddInline = { bg = colors.green, fg = colors.bg },
		GitSignsChangeInline = { bg = colors.yellow, fg = colors.bg },
		GitSignsDeleteInline = { bg = colors.red, fg = colors.bg },

		-- Word diff
		GitSignsAddLnInline = { bg = colors.green, fg = colors.bg },
		GitSignsChangeLnInline = { bg = colors.yellow, fg = colors.bg },
		GitSignsDeleteLnInline = { bg = colors.red, fg = colors.bg },

		-- Current line blame
		GitSignsCurrentLineBlame = { fg = colors.comment, italic = true },
	}
end

return M
