-- mason.nvim integration
-- https://github.com/williamboman/mason.nvim

local M = {}

function M.get(colors, _)
	return {
		-- Headers
		MasonHeader = { fg = colors.base, bg = colors.blue, style = { "bold" } },
		MasonHeaderSecondary = { fg = colors.base, bg = colors.mauve, style = { "bold" } },

		-- Highlight
		MasonHighlight = { fg = colors.blue },
		MasonHighlightBlock = { fg = colors.base, bg = colors.blue },
		MasonHighlightBlockBold = { fg = colors.base, bg = colors.blue, style = { "bold" } },
		MasonHighlightSecondary = { fg = colors.mauve },
		MasonHighlightBlockSecondary = { fg = colors.base, bg = colors.mauve },
		MasonHighlightBlockBoldSecondary = { fg = colors.base, bg = colors.mauve, style = { "bold" } },

		-- Links
		MasonLink = { fg = colors.sapphire, style = { "underline" } },

		-- Muted text
		MasonMuted = { fg = colors.subtext0 },
		MasonMutedBlock = { fg = colors.subtext0, bg = colors.surface0 },
		MasonMutedBlockBold = { fg = colors.subtext0, bg = colors.surface0, style = { "bold" } },

		-- Package states
		MasonError = { fg = colors.error },
		MasonWarning = { fg = colors.warning },
		MasonHeading = { fg = colors.text, style = { "bold" } },
	}
end

return M
