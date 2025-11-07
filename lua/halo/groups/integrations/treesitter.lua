local M = {}

function M.get(colors, _)
	return {
		-- nvim-treesitter-context
		TreesitterContext = { bg = colors.bg_dark },
		TreesitterContextLineNumber = { fg = colors.comment, bg = colors.bg_dark },
		TreesitterContextBottom = { underline = true, sp = colors.border },

		-- TreesitterContext separator
		TreesitterContextSeparator = { fg = colors.border },
	}
end

return M
