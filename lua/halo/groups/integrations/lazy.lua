-- lazy.nvim integration
-- https://github.com/folke/lazy.nvim

local M = {}

function M.get(colors, _)
	return {
		-- lazy.nvim UI
		LazyProgressDone = { fg = colors.green, style = { "bold" } },
		LazyProgressTodo = { fg = colors.overlay0 },

		-- Headers and titles
		LazyH1 = { fg = colors.base, bg = colors.blue, style = { "bold" } },
		LazyH2 = { fg = colors.blue, style = { "bold" } },

		-- Buttons
		LazyButton = { bg = colors.surface1 },
		LazyButtonActive = { fg = colors.base, bg = colors.blue, style = { "bold" } },

		-- Special text
		LazySpecial = { fg = colors.sky },
		LazyReasonPlugin = { fg = colors.red },
		LazyReasonRuntime = { fg = colors.mauve },
		LazyReasonCmd = { fg = colors.yellow },
		LazyReasonSource = { fg = colors.teal },
		LazyReasonFt = { fg = colors.peach },
		LazyReasonKeys = { fg = colors.sapphire },
		LazyReasonEvent = { fg = colors.pink },
		LazyReasonStart = { fg = colors.green },
		LazyReasonImport = { fg = colors.lavender },

		-- Operations
		LazyOperationInstall = { fg = colors.green },
		LazyOperationUpdate = { fg = colors.blue },
		LazyOperationClean = { fg = colors.red },
		LazyOperationLog = { fg = colors.yellow },
		LazyOperationCheck = { fg = colors.teal },
		LazyOperationProfile = { fg = colors.mauve },
		LazyOperationSync = { fg = colors.sapphire },

		-- Directories and files
		LazyDir = { fg = colors.blue },
		LazyUrl = { fg = colors.sapphire, style = { "underline" } },

		-- Commit info
		LazyCommit = { fg = colors.green },
		LazyCommitType = { fg = colors.mauve },
		LazyCommitScope = { fg = colors.sky },
		LazyCommitIssue = { fg = colors.pink },

		-- Properties
		LazyProp = { fg = colors.subtext1 },
		LazyValue = { fg = colors.text },

		-- Diagnostic-like
		LazyTaskOutput = { fg = colors.text },
		LazyTaskError = { fg = colors.error },
	}
end

return M
