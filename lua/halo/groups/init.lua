local M = {}

function M.setup(colors, config)
	local theme = {}

	-- Load all highlight group modules
	local editor = require("halo.groups.editor").get(colors, config)
	local syntax = require("halo.groups.syntax").get(colors, config)
	local treesitter = require("halo.groups.treesitter").get(colors, config)
	local lsp = require("halo.groups.lsp").get(colors, config)

	-- Merge all groups
	theme = vim.tbl_deep_extend("force", theme, editor, syntax, treesitter, lsp)

	-- Load integrations
	if config.default_integrations or config.integrations then
		local integrations = require("halo.groups.integrations")
		theme = vim.tbl_deep_extend("force", theme, integrations.get(colors, config))
	end

	return theme
end

return M
