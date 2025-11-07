local M = {}

function M.get(colors, _)
	return {
		-- nvim-tree
		NvimTreeNormal = { fg = colors.fg, bg = colors.bg_sidebar },
		NvimTreeNormalNC = { fg = colors.fg, bg = colors.bg_sidebar },
		NvimTreeEndOfBuffer = { fg = colors.bg_sidebar },
		NvimTreeWinSeparator = { fg = colors.border, bg = colors.bg_sidebar },

		NvimTreeRootFolder = { fg = colors.blue, bold = true },
		NvimTreeFolderIcon = { fg = colors.blue },
		NvimTreeFolderName = { fg = colors.fg },
		NvimTreeEmptyFolderName = { fg = colors.comment },
		NvimTreeOpenedFolderName = { fg = colors.blue },
		NvimTreeSymlink = { fg = colors.cyan },

		NvimTreeIndentMarker = { fg = colors.comment },
		NvimTreeImageFile = { fg = colors.purple },
		NvimTreeSpecialFile = { fg = colors.orange },
		NvimTreeExecFile = { fg = colors.green },

		-- Git
		NvimTreeGitDirty = { fg = colors.yellow },
		NvimTreeGitStaged = { fg = colors.green },
		NvimTreeGitMerge = { fg = colors.orange },
		NvimTreeGitRenamed = { fg = colors.purple },
		NvimTreeGitNew = { fg = colors.green },
		NvimTreeGitDeleted = { fg = colors.red },
		NvimTreeGitIgnored = { fg = colors.comment },

		-- LSP diagnostics
		NvimTreeLspDiagnosticsError = { fg = colors.error },
		NvimTreeLspDiagnosticsWarning = { fg = colors.warning },
		NvimTreeLspDiagnosticsInformation = { fg = colors.info },
		NvimTreeLspDiagnosticsHint = { fg = colors.hint },

		-- Misc
		NvimTreeWindowPicker = { fg = colors.bg, bg = colors.blue, bold = true },
	}
end

return M
