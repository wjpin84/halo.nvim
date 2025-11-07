local M = {}

function M.get(colors, config)
	local bg = config.transparent_background and "NONE" or colors.bg_float

	return {
		-- Background
		NotifyBackground = { bg = bg },

		-- ERROR level
		NotifyERRORBorder = { fg = colors.red },
		NotifyERRORIcon = { fg = colors.red },
		NotifyERRORTitle = { fg = colors.red, italic = true },

		-- WARN level
		NotifyWARNBorder = { fg = colors.yellow },
		NotifyWARNIcon = { fg = colors.yellow },
		NotifyWARNTitle = { fg = colors.yellow, italic = true },

		-- INFO level
		NotifyINFOBorder = { fg = colors.blue },
		NotifyINFOIcon = { fg = colors.blue },
		NotifyINFOTitle = { fg = colors.blue, italic = true },

		-- DEBUG level
		NotifyDEBUGBorder = { fg = colors.orange },
		NotifyDEBUGIcon = { fg = colors.orange },
		NotifyDEBUGTitle = { fg = colors.orange, italic = true },

		-- TRACE level
		NotifyTRACEBorder = { fg = colors.purple },
		NotifyTRACEIcon = { fg = colors.purple },
		NotifyTRACETitle = { fg = colors.purple, italic = true },
	}
end

return M
