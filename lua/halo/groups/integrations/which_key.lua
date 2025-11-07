-- which-key.nvim integration
-- https://github.com/folke/which-key.nvim

local M = {}

function M.get(colors, _)
	return {
		-- Border
		WhichKeyBorder = { fg = colors.blue },
		WhichKeyFloat = { bg = colors.mantle },

		-- Key elements
		WhichKey = { fg = colors.blue, style = { "bold" } },
		WhichKeyGroup = { fg = colors.mauve },
		WhichKeyDesc = { fg = colors.text },
		WhichKeySeparator = { fg = colors.overlay0 },

		-- Special
		WhichKeyIcon = { fg = colors.sapphire },
		WhichKeyIconAzure = { fg = colors.sapphire },
		WhichKeyIconBlue = { fg = colors.blue },
		WhichKeyIconCyan = { fg = colors.teal },
		WhichKeyIconGreen = { fg = colors.green },
		WhichKeyIconGrey = { fg = colors.overlay1 },
		WhichKeyIconOrange = { fg = colors.orange },
		WhichKeyIconPurple = { fg = colors.mauve },
		WhichKeyIconRed = { fg = colors.red },
		WhichKeyIconYellow = { fg = colors.yellow },

		-- Value
		WhichKeyValue = { fg = colors.subtext1 },
	}
end

return M
