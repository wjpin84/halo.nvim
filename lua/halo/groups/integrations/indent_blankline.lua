-- indent-blankline.nvim integration
-- https://github.com/lukas-reineke/indent-blankline.nvim

local M = {}

function M.get(colors, config)
	local indent_config = config.integrations.indent_blankline
	if type(indent_config) == "table" and indent_config.enabled == false then
		return {}
	end

	local colored = type(indent_config) == "table" and indent_config.colored_indent_levels or false

	local highlights = {
		-- v3 highlight groups
		IblIndent = { fg = colors.surface1 },
		IblWhitespace = { fg = colors.surface1 },
		IblScope = { fg = colors.overlay0, style = { "bold" } },

		-- v2 highlight groups (for backwards compatibility)
		IndentBlanklineChar = { fg = colors.surface1 },
		IndentBlanklineSpaceChar = { fg = colors.surface1 },
		IndentBlanklineContextChar = { fg = colors.overlay0, style = { "bold" } },
		IndentBlanklineContextStart = { sp = colors.overlay0, style = { "underline" } },
	}

	if colored then
		highlights.IblScope1 = { fg = colors.red }
		highlights.IblScope2 = { fg = colors.peach }
		highlights.IblScope3 = { fg = colors.yellow }
		highlights.IblScope4 = { fg = colors.green }
		highlights.IblScope5 = { fg = colors.sapphire }
		highlights.IblScope6 = { fg = colors.blue }
		highlights.IblScope7 = { fg = colors.mauve }
	end

	return highlights
end

return M
