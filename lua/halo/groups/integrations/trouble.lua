-- trouble.nvim integration
-- https://github.com/folke/trouble.nvim

local M = {}

function M.get(colors, _)
	return {
		-- Window
		TroubleNormal = { fg = colors.text, bg = colors.base },
		TroubleNormalNC = { fg = colors.text, bg = colors.mantle },

		-- Text
		TroubleText = { fg = colors.text },
		TroubleTextError = { fg = colors.error },
		TroubleTextWarning = { fg = colors.warning },
		TroubleTextInformation = { fg = colors.info },
		TroubleTextHint = { fg = colors.hint },

		-- Icons
		TroubleIcon = { fg = colors.blue },
		TroubleIconError = { fg = colors.error },
		TroubleIconWarning = { fg = colors.warning },
		TroubleIconInformation = { fg = colors.info },
		TroubleIconHint = { fg = colors.hint },

		-- Source
		TroubleSource = { fg = colors.subtext0 },
		TroubleCode = { fg = colors.overlay2 },

		-- Location
		TroubleFile = { fg = colors.blue },
		TroubleDirectory = { fg = colors.sapphire },
		TroubleLocation = { fg = colors.overlay1 },

		-- Line number
		TroubleFoldIcon = { fg = colors.overlay1 },
		TroubleCount = { fg = colors.mauve, bg = colors.surface0 },
		TroubleSignError = { fg = colors.error },
		TroubleSignWarning = { fg = colors.warning },
		TroubleSignInformation = { fg = colors.info },
		TroubleSignHint = { fg = colors.hint },
		TroubleSignOther = { fg = colors.pink },

		-- Preview
		TroublePreview = { bg = colors.surface0 },
		TroubleIndent = { fg = colors.surface1 },
	}
end

return M
