local M = {}

function M.get(colors, _)
	return {
		-- Main telescope window
		TelescopeBorder = { fg = colors.border, bg = colors.bg_float },
		TelescopeNormal = { fg = colors.fg, bg = colors.bg_float },
		TelescopeTitle = { fg = colors.blue, bold = true },

		-- Prompt
		TelescopePromptNormal = { fg = colors.fg, bg = colors.bg_dark },
		TelescopePromptBorder = { fg = colors.border, bg = colors.bg_dark },
		TelescopePromptTitle = { fg = colors.orange, bold = true },
		TelescopePromptPrefix = { fg = colors.blue },
		TelescopePromptCounter = { fg = colors.comment },

		-- Results
		TelescopeResultsNormal = { fg = colors.fg, bg = colors.bg_float },
		TelescopeResultsBorder = { fg = colors.border, bg = colors.bg_float },
		TelescopeResultsTitle = { fg = colors.green, bold = true },

		-- Preview
		TelescopePreviewNormal = { fg = colors.fg, bg = colors.bg_float },
		TelescopePreviewBorder = { fg = colors.border, bg = colors.bg_float },
		TelescopePreviewTitle = { fg = colors.cyan, bold = true },

		-- Selection
		TelescopeSelection = { fg = colors.fg, bg = colors.bg_highlight, bold = true },
		TelescopeSelectionCaret = { fg = colors.blue, bg = colors.bg_highlight },
		TelescopeMultiSelection = { fg = colors.purple, bg = colors.bg_highlight },
		TelescopeMultiIcon = { fg = colors.purple },

		-- Matching
		TelescopeMatching = { fg = colors.blue, bold = true },
	}
end

return M
