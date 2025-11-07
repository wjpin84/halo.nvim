local M = {}

function M.get(colors, _)
	return {
		-- LSP related plugins
		LspSagaCodeActionTitle = { fg = colors.purple, bold = true },
		LspSagaCodeActionBorder = { fg = colors.border },
		LspSagaCodeActionContent = { fg = colors.fg },

		LspSagaDiagnosticBorder = { fg = colors.border },
		LspSagaDiagnosticHeader = { fg = colors.blue, bold = true },
		LspSagaDiagnosticSource = { fg = colors.comment },

		LspSagaHoverBorder = { fg = colors.border },
		LspSagaRenameBorder = { fg = colors.border },
		LspSagaRenamePromptPrefix = { fg = colors.orange },

		LspSagaFinderSelection = { fg = colors.bg, bg = colors.blue },
		LspSagaAutoPreview = { fg = colors.comment },

		LspSagaSignatureHelpBorder = { fg = colors.border },
		LspSagaShTruncateLine = { fg = colors.border },

		LspSagaDefPreviewBorder = { fg = colors.border },
		LspSagaLspFinderBorder = { fg = colors.border },
	}
end

return M
