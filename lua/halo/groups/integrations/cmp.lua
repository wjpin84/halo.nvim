local M = {}

function M.get(colors, _)
	return {
		-- nvim-cmp (autocompletion)
		CmpItemAbbr = { fg = colors.fg },
		CmpItemAbbrDeprecated = { fg = colors.comment, strikethrough = true },
		CmpItemAbbrMatch = { fg = colors.blue, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = colors.blue, bold = true },

		CmpItemKindDefault = { fg = colors.fg },
		CmpItemMenu = { fg = colors.comment },

		-- Kind icons
		CmpItemKindText = { fg = colors.fg },
		CmpItemKindMethod = { fg = colors.blue },
		CmpItemKindFunction = { fg = colors.blue },
		CmpItemKindConstructor = { fg = colors.yellow },
		CmpItemKindField = { fg = colors.cyan },
		CmpItemKindVariable = { fg = colors.purple },
		CmpItemKindClass = { fg = colors.yellow },
		CmpItemKindInterface = { fg = colors.yellow },
		CmpItemKindModule = { fg = colors.blue },
		CmpItemKindProperty = { fg = colors.cyan },
		CmpItemKindUnit = { fg = colors.orange },
		CmpItemKindValue = { fg = colors.orange },
		CmpItemKindEnum = { fg = colors.yellow },
		CmpItemKindKeyword = { fg = colors.purple },
		CmpItemKindSnippet = { fg = colors.green },
		CmpItemKindColor = { fg = colors.cyan },
		CmpItemKindFile = { fg = colors.blue },
		CmpItemKindReference = { fg = colors.cyan },
		CmpItemKindFolder = { fg = colors.blue },
		CmpItemKindEnumMember = { fg = colors.orange },
		CmpItemKindConstant = { fg = colors.orange },
		CmpItemKindStruct = { fg = colors.yellow },
		CmpItemKindEvent = { fg = colors.magenta },
		CmpItemKindOperator = { fg = colors.cyan },
		CmpItemKindTypeParameter = { fg = colors.yellow },

		-- cmp-git
		CmpItemKindCommit = { fg = colors.green },
		CmpItemKindBranch = { fg = colors.purple },
		CmpItemKindPullRequest = { fg = colors.blue },
		CmpItemKindIssue = { fg = colors.yellow },
	}
end

return M
