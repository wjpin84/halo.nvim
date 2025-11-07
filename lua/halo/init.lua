local M = {}

local config = require("halo.config")
local utils = require("halo.utils")

-- Setup function called by user
function M.setup(user_config)
	config.set_options(user_config)
end

-- Load the colorscheme
function M.load()
	-- Reset highlighting
	if vim.g.colors_name then
		vim.cmd("highlight clear")
	end

	if vim.fn.exists("syntax_on") then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true

	local cfg = config.options
	local variant = cfg.variant

	-- Handle auto variant selection
	if variant == "auto" then
		variant = vim.o.background == "light" and cfg.background.light or cfg.background.dark
	end

	vim.g.colors_name = "halo"

	-- Get the color palette
	local palettes = require("halo.palettes")
	local colors = palettes.get_palette(variant)

	-- Apply color overrides if any
	if cfg.color_overrides and cfg.color_overrides[variant] then
		colors = vim.tbl_deep_extend("force", colors, cfg.color_overrides[variant])
	elseif cfg.color_overrides and cfg.color_overrides.all then
		colors = vim.tbl_deep_extend("force", colors, cfg.color_overrides.all)
	end

	-- Generate highlight groups
	local theme = require("halo.groups").setup(colors, cfg)

	-- Apply custom highlights
	if type(cfg.custom_highlights) == "function" then
		theme = utils.merge_highlights(theme, cfg.custom_highlights(colors))
	elseif type(cfg.custom_highlights) == "table" then
		theme = utils.merge_highlights(theme, cfg.custom_highlights)
	end

	-- Process and apply highlights
	for group, settings in pairs(theme) do
		-- Convert style array to individual boolean attributes
		if settings.style then
			local styles = type(settings.style) == "table" and settings.style or { settings.style }
			for _, style in ipairs(styles) do
				settings[style] = true
			end
			settings.style = nil
		end
		vim.api.nvim_set_hl(0, group, settings)
	end

	-- Set terminal colors if enabled
	if cfg.term_colors then
		M.set_terminal_colors(colors)
	end
end

-- Set terminal colors
function M.set_terminal_colors(colors)
	-- Dark variants
	vim.g.terminal_color_0 = colors.surface0
	vim.g.terminal_color_1 = colors.red
	vim.g.terminal_color_2 = colors.green
	vim.g.terminal_color_3 = colors.yellow
	vim.g.terminal_color_4 = colors.blue
	vim.g.terminal_color_5 = colors.mauve
	vim.g.terminal_color_6 = colors.teal
	vim.g.terminal_color_7 = colors.text

	-- Bright variants
	vim.g.terminal_color_8 = colors.overlay0
	vim.g.terminal_color_9 = colors.red
	vim.g.terminal_color_10 = colors.green
	vim.g.terminal_color_11 = colors.yellow
	vim.g.terminal_color_12 = colors.blue
	vim.g.terminal_color_13 = colors.mauve
	vim.g.terminal_color_14 = colors.teal
	vim.g.terminal_color_15 = colors.subtext1
end

-- Get colors for external use
function M.get_colors(variant)
	local palettes = require("halo.palettes")
	return palettes.get_palette(variant)
end

return M
