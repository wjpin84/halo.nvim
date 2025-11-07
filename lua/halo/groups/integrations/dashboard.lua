local M = {}

function M.get(colors, _)
	return {
		-- Shortcuts/Keybindings
		DashboardShortCut = { fg = colors.cyan },
		DashboardKey = { fg = colors.orange, bold = true },

		-- Header (ASCII art)
		DashboardHeader = { fg = colors.blue },

		-- Center section (menu items)
		DashboardCenter = { fg = colors.green },
		DashboardDesc = { fg = colors.fg },
		DashboardIcon = { fg = colors.purple, bold = true },

		-- Footer
		DashboardFooter = { fg = colors.yellow, italic = true },

		-- MRU (Most Recently Used) and Projects
		DashboardMruTitle = { fg = colors.blue, bold = true },
		DashboardProjectTitle = { fg = colors.blue, bold = true },
		DashboardFiles = { fg = colors.cyan },
	}
end

return M
