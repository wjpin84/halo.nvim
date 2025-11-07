local M = {}

function M.get(colors, _)
	return {
		-- Shortcuts/Keybindings
		AlphaShortcut = { fg = colors.green },

		-- Header (ASCII art)
		AlphaHeader = { fg = colors.blue },
		AlphaHeaderLabel = { fg = colors.orange },

		-- Buttons/Menu items
		AlphaButtons = { fg = colors.cyan },

		-- Footer
		AlphaFooter = { fg = colors.yellow, italic = true },
	}
end

return M
