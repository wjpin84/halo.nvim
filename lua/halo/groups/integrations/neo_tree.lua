-- neo-tree.nvim integration
-- https://github.com/nvim-neo-tree/neo-tree.nvim

local M = {}

function M.get(colors, _)
	return {
		-- Root and title
		NeoTreeRootName = { fg = colors.blue, style = { "bold" } },
		NeoTreeTitleBar = { fg = colors.base, bg = colors.blue, style = { "bold" } },

		-- Files and directories
		NeoTreeFileName = { fg = colors.text },
		NeoTreeFileNameOpened = { fg = colors.green },
		NeoTreeDirectoryName = { fg = colors.blue },
		NeoTreeDirectoryIcon = { fg = colors.sapphire },

		-- Symlinks
		NeoTreeSymbolicLinkTarget = { fg = colors.teal },

		-- Git status
		NeoTreeGitAdded = { fg = colors.green },
		NeoTreeGitConflict = { fg = colors.red },
		NeoTreeGitDeleted = { fg = colors.red },
		NeoTreeGitIgnored = { fg = colors.overlay0 },
		NeoTreeGitModified = { fg = colors.yellow },
		NeoTreeGitUnstaged = { fg = colors.yellow },
		NeoTreeGitUntracked = { fg = colors.mauve },
		NeoTreeGitStaged = { fg = colors.green },

		-- File stats
		NeoTreeModified = { fg = colors.orange },
		NeoTreeIndentMarker = { fg = colors.surface1 },
		NeoTreeExpander = { fg = colors.overlay1 },

		-- Floating window
		NeoTreeNormal = { fg = colors.text, bg = colors.base },
		NeoTreeNormalNC = { fg = colors.text, bg = colors.mantle },
		NeoTreeFloatBorder = { fg = colors.blue, bg = colors.mantle },
		NeoTreeFloatTitle = { fg = colors.base, bg = colors.blue, style = { "bold" } },

		-- Cursor line
		NeoTreeCursorLine = { bg = colors.surface0 },

		-- Dim text
		NeoTreeDimText = { fg = colors.overlay0 },

		-- Filter and preview
		NeoTreeFilterTerm = { fg = colors.green, style = { "bold" } },
		NeoTreePreview = { bg = colors.surface0 },

		-- Tabs
		NeoTreeTabActive = { fg = colors.text, bg = colors.base, style = { "bold" } },
		NeoTreeTabInactive = { fg = colors.overlay1, bg = colors.mantle },
		NeoTreeTabSeparatorActive = { fg = colors.blue, bg = colors.base },
		NeoTreeTabSeparatorInactive = { fg = colors.overlay0, bg = colors.mantle },
	}
end

return M
