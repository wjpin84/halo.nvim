local M = {}

---@class HaloConfig
M.defaults = {
	variant = "auto", -- auto, unsc-dark, unsc-light, covenant-dark, covenant-light, forerunner-dark, forerunner-light, banished-dark, banished-light
	background = { -- :h background
		light = "unsc-light",
		dark = "unsc-dark",
	},
	transparent_background = false, -- disables setting the background color
	term_colors = true, -- sets terminal colors (e.g. `g:terminal_color_0`)
	dim_inactive = {
		enabled = false, -- dims the background color of inactive window
		shade = "dark",
		percentage = 0.15,
	},
	no_italic = false, -- Force no italic
	no_bold = false, -- Force no bold
	no_underline = false, -- Force no underline
	styles = { -- Handles the styles of general hi groups (see `:h highlight-args`)
		comments = { "italic" },
		conditionals = { "italic" },
		loops = {},
		functions = {},
		keywords = {},
		strings = {},
		variables = {},
		numbers = {},
		booleans = {},
		properties = {},
		types = {},
		operators = {},
	},
	color_overrides = {}, -- Override specific colors per variant
	custom_highlights = {}, -- Override specific highlight groups
	default_integrations = true,
	integrations = {
		treesitter = true,
		native_lsp = {
			enabled = true,
			virtual_text = {
				errors = { "italic" },
				hints = { "italic" },
				warnings = { "italic" },
				information = { "italic" },
			},
			underlines = {
				errors = { "underline" },
				hints = { "underline" },
				warnings = { "underline" },
				information = { "underline" },
			},
			inlay_hints = {
				background = true,
			},
		},
		cmp = true,
		gitsigns = true,
		telescope = true,
		nvimtree = true,
		neotree = true,
		dashboard = true,
		alpha = true,
		indent_blankline = {
			enabled = true,
			colored_indent_levels = false,
		},
		mini = true,
		lazy = true,
		mason = true,
		which_key = true,
		trouble = true,
		-- Newly added integrations
		snacks = true,
		opencode = true,
		notify = true,
		noice = true,
		-- Add more integrations as we implement them
	},
	compile = {
		enabled = false, -- Will enable after implementing compile system
		path = vim.fn.stdpath("cache") .. "/halo",
		suffix = "_compiled",
	},
	dashboard_headers = {
		enabled = true, -- Enable theme-specific dashboard headers
		custom_headers = {}, -- Override headers per variant: { ["unsc-dark"] = {...} }
	},
}

---@type HaloConfig
M.options = {}

function M.set_options(opts)
	M.options = vim.tbl_deep_extend("force", M.defaults, opts or {})
end

return M
