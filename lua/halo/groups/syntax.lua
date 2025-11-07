local M = {}
local utils = require("halo.utils")

function M.get(colors, config)
	local theme = {}

	-- Comments
	theme.Comment =
		vim.tbl_extend("force", { fg = colors.overlay1 }, utils.apply_styles(config.styles.comments or {}, config))
	theme.SpecialComment =
		vim.tbl_extend("force", { fg = colors.overlay2 }, utils.apply_styles(config.styles.comments or {}, config))

	-- Constants
	theme.Constant = { fg = colors.peach }
	theme.String =
		vim.tbl_extend("force", { fg = colors.green }, utils.apply_styles(config.styles.strings or {}, config))
	theme.Character = { fg = colors.teal }
	theme.Number =
		vim.tbl_extend("force", { fg = colors.peach }, utils.apply_styles(config.styles.numbers or {}, config))
	theme.Boolean =
		vim.tbl_extend("force", { fg = colors.peach }, utils.apply_styles(config.styles.booleans or {}, config))
	theme.Float = { fg = colors.peach }

	-- Identifiers
	theme.Identifier =
		vim.tbl_extend("force", { fg = colors.flamingo }, utils.apply_styles(config.styles.variables or {}, config))
	theme.Function =
		vim.tbl_extend("force", { fg = colors.blue }, utils.apply_styles(config.styles.functions or {}, config))

	-- Statements
	theme.Statement =
		vim.tbl_extend("force", { fg = colors.mauve }, utils.apply_styles(config.styles.keywords or {}, config))
	theme.Conditional =
		vim.tbl_extend("force", { fg = colors.red }, utils.apply_styles(config.styles.conditionals or {}, config))
	theme.Repeat = vim.tbl_extend("force", { fg = colors.red }, utils.apply_styles(config.styles.loops or {}, config))
	theme.Label = { fg = colors.sapphire }
	theme.Operator =
		vim.tbl_extend("force", { fg = colors.sky }, utils.apply_styles(config.styles.operators or {}, config))
	theme.Keyword =
		vim.tbl_extend("force", { fg = colors.mauve }, utils.apply_styles(config.styles.keywords or {}, config))
	theme.Exception = { fg = colors.red }

	-- PreProc
	theme.PreProc = { fg = colors.pink }
	theme.Include = { fg = colors.pink }
	theme.Define = { fg = colors.pink }
	theme.Macro = { fg = colors.pink }
	theme.PreCondit = { fg = colors.pink }

	-- Types
	theme.Type = vim.tbl_extend("force", { fg = colors.yellow }, utils.apply_styles(config.styles.types or {}, config))
	theme.StorageClass = { fg = colors.yellow }
	theme.Structure = { fg = colors.yellow }
	theme.Typedef = { fg = colors.yellow }

	-- Special
	theme.Special = { fg = colors.blue }
	theme.SpecialChar = { fg = colors.rosewater }
	theme.Tag = { fg = colors.peach }
	theme.Delimiter = { fg = colors.overlay2 }
	theme.Debug = { fg = colors.peach }

	-- Underlined
	theme.Underlined = { underline = true }

	-- Ignore
	theme.Ignore = { fg = colors.overlay0 }

	-- Error
	theme.Error = { fg = colors.red }

	-- Todo
	theme.Todo = { fg = colors.yellow, bg = colors.surface0, bold = not config.no_bold }

	return theme
end

return M
