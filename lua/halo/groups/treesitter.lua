local M = {}

-- Treesitter highlight groups
-- These are used by nvim-treesitter for accurate syntax highlighting
function M.get(colors, config)
	local highlights = {
		-- Identifiers
		["@variable"] = { fg = colors.fg, style = config.styles.variables },
		["@variable.builtin"] = { fg = colors.red, style = config.styles.variables },
		["@variable.parameter"] = { fg = colors.orange, style = config.styles.variables },
		["@variable.member"] = { fg = colors.cyan },

		-- Constants
		["@constant"] = { fg = colors.orange },
		["@constant.builtin"] = { fg = colors.orange },
		["@constant.macro"] = { fg = colors.purple, style = config.styles.keywords },

		-- Modules and namespaces
		["@module"] = { fg = colors.blue },
		["@module.builtin"] = { fg = colors.red },
		["@label"] = { fg = colors.purple },

		-- Literals
		["@string"] = { fg = colors.green, style = config.styles.strings },
		["@string.documentation"] = { fg = colors.yellow },
		["@string.regexp"] = { fg = colors.blue },
		["@string.escape"] = { fg = colors.magenta },
		["@string.special"] = { fg = colors.blue },
		["@string.special.symbol"] = { fg = colors.fg },
		["@string.special.url"] = { fg = colors.blue, underline = true },
		["@string.special.path"] = { fg = colors.green },

		["@character"] = { fg = colors.green },
		["@character.special"] = { fg = colors.magenta },

		["@boolean"] = { fg = colors.orange },
		["@number"] = { fg = colors.orange },
		["@number.float"] = { fg = colors.orange },

		-- Types
		["@type"] = { fg = colors.yellow, style = config.styles.types },
		["@type.builtin"] = { fg = colors.yellow, style = config.styles.types },
		["@type.definition"] = { fg = colors.yellow },
		["@type.qualifier"] = { fg = colors.purple, style = config.styles.keywords },

		["@attribute"] = { fg = colors.cyan },
		["@property"] = { fg = colors.cyan },

		-- Functions
		["@function"] = { fg = colors.blue, style = config.styles.functions },
		["@function.builtin"] = { fg = colors.cyan, style = config.styles.functions },
		["@function.call"] = { fg = colors.blue, style = config.styles.functions },
		["@function.macro"] = { fg = colors.purple },
		["@function.method"] = { fg = colors.blue, style = config.styles.functions },
		["@function.method.call"] = { fg = colors.blue, style = config.styles.functions },

		["@constructor"] = { fg = colors.yellow },
		["@operator"] = { fg = colors.cyan },

		-- Keywords
		["@keyword"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.coroutine"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.function"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.operator"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.import"] = { fg = colors.magenta, style = config.styles.keywords },
		["@keyword.storage"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.repeat"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.return"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.debug"] = { fg = colors.red },
		["@keyword.exception"] = { fg = colors.purple, style = config.styles.keywords },

		["@keyword.conditional"] = { fg = colors.purple, style = config.styles.keywords },
		["@keyword.conditional.ternary"] = { fg = colors.cyan },
		["@keyword.directive"] = { fg = colors.purple },
		["@keyword.directive.define"] = { fg = colors.purple },

		-- Punctuation
		["@punctuation.delimiter"] = { fg = colors.cyan },
		["@punctuation.bracket"] = { fg = colors.fg_dark },
		["@punctuation.special"] = { fg = colors.cyan },

		-- Comments
		["@comment"] = { fg = colors.comment, style = config.styles.comments },
		["@comment.documentation"] = { fg = colors.comment },
		["@comment.error"] = { fg = colors.error },
		["@comment.warning"] = { fg = colors.warning },
		["@comment.todo"] = { fg = colors.info },
		["@comment.note"] = { fg = colors.hint },

		-- Markup (for Markdown, etc.)
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },

		["@markup.heading"] = { fg = colors.blue, bold = true },
		["@markup.heading.1"] = { fg = colors.sky, bold = true },
		["@markup.heading.2"] = { fg = colors.cyan, bold = true },
		["@markup.heading.3"] = { fg = colors.lavender, bold = true },
		["@markup.heading.4"] = { fg = colors.peach, bold = true },
		["@markup.heading.5"] = { fg = colors.purple, bold = true },
		["@markup.heading.6"] = { fg = colors.magenta, bold = true },

		["@markup.quote"] = { fg = colors.gray, italic = true },
		["@markup.math"] = { fg = colors.blue },
		["@markup.environment"] = { fg = colors.purple },

		["@markup.link"] = { fg = colors.blue },
		["@markup.link.label"] = { fg = colors.cyan },
		["@markup.link.url"] = { fg = colors.blue, underline = true },

		["@markup.raw"] = { fg = colors.green },
		["@markup.raw.block"] = { fg = colors.fg },

		["@markup.list"] = { fg = colors.cyan },
		["@markup.list.checked"] = { fg = colors.green },
		["@markup.list.unchecked"] = { fg = colors.fg },

		-- Diff
		["@diff.plus"] = { link = "DiffAdd" },
		["@diff.minus"] = { link = "DiffDelete" },
		["@diff.delta"] = { link = "DiffChange" },

		-- Tags (HTML/XML)
		["@tag"] = { fg = colors.purple },
		["@tag.attribute"] = { fg = colors.cyan },
		["@tag.delimiter"] = { fg = colors.fg_dark },

		-- Language specific
		-- Bash
		["@function.builtin.bash"] = { fg = colors.cyan },

		-- C/C++
		["@type.qualifier.c"] = { fg = colors.purple },
		["@type.qualifier.cpp"] = { fg = colors.purple },

		-- CSS
		["@property.css"] = { fg = colors.cyan },
		["@property.id.css"] = { fg = colors.blue },
		["@property.class.css"] = { fg = colors.yellow },

		-- JavaScript/TypeScript
		["@constructor.javascript"] = { fg = colors.yellow },
		["@constructor.typescript"] = { fg = colors.yellow },

		-- JSON
		["@label.json"] = { fg = colors.blue },

		-- Lua
		["@constructor.lua"] = { fg = colors.cyan },

		-- Markdown
		["@markup.raw.markdown_inline"] = { fg = colors.green },
		["@markup.link.label.markdown_inline"] = { fg = colors.cyan },

		-- Python
		["@variable.builtin.python"] = { fg = colors.red },

		-- Ruby
		["@symbol.ruby"] = { fg = colors.cyan },

		-- Rust
		["@constant.rust"] = { fg = colors.orange },
		["@type.qualifier.rust"] = { fg = colors.purple },

		-- TOML
		["@property.toml"] = { fg = colors.blue },

		-- YAML
		["@field.yaml"] = { fg = colors.blue },
	}

	return highlights
end

return M
