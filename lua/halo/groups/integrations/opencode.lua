local M = {}

-- OpenCode.nvim integration
-- Improves readability of its input / UI elements
-- Ensures proper contrast in both light and dark modes

function M.get(colors, config)
	local theme = {}

	-- Input prompt groups (main text input area)
	theme.OpenCodeInput = { fg = colors.text, bg = colors.surface1, ctermfg = 15, ctermbg = 0 }
	theme.OpenCodeInputBorder = { fg = colors.overlay2, bg = colors.surface1 }
	theme.OpenCodeInputTitle = { fg = colors.mauve or colors.blue, bg = colors.surface1, bold = not config.no_bold }

	-- Normal text in OpenCode windows (fallback for any text rendering)
	theme.OpencodeNormal = { fg = colors.text, bg = colors.base }
	theme.OpencodeFloat = { fg = colors.text, bg = colors.surface0 }
	theme.OpencodeText = { fg = colors.text }

	-- Context display groups (case-sensitive variations)
	theme.OpencodeContextPlaceholder = { fg = colors.yellow, italic = true }
	theme.OpencodeContextValue = { fg = colors.green }
	theme.OpenCodeContextPlaceholder = { fg = colors.yellow, italic = true }
	theme.OpenCodeContextValue = { fg = colors.green }

	-- Standard prompt groups (fallback)
	theme.Prompt = { fg = colors.text, bg = colors.surface1 }
	theme.PromptBorder = { fg = colors.overlay2, bg = colors.surface1 }

	-- Selection / cursorline inside input lists
	theme.OpenCodeSelection = { fg = colors.base, bg = colors.mauve, bold = not config.no_bold }

	-- Additional UI elements that OpenCode might use
	theme.OpenCodeBorder = { fg = colors.overlay2 }
	theme.OpenCodeTitle = { fg = colors.mauve or colors.blue, bold = not config.no_bold }
	theme.OpenCodeHeader = { fg = colors.blue, bold = not config.no_bold }
	theme.OpenCodeFooter = { fg = colors.overlay1 }

	-- Code blocks within OpenCode (if any)
	theme.OpenCodeCode = { fg = colors.text, bg = colors.surface0 }
	theme.OpenCodeCodeBorder = { fg = colors.overlay1, bg = colors.surface0 }

	return theme
end

return M
