local M = {}

-- LSP highlight groups including diagnostics and semantic tokens
function M.get(colors, _)
	local highlights = {
		-- LSP References
		LspReferenceText = { bg = colors.bg_highlight },
		LspReferenceRead = { bg = colors.bg_highlight },
		LspReferenceWrite = { bg = colors.bg_highlight, underline = true },

		-- LSP Signature Help
		LspSignatureActiveParameter = { fg = colors.orange, bold = true },

		-- LSP Code Lens
		LspCodeLens = { fg = colors.comment },
		LspCodeLensSeparator = { fg = colors.comment },

		-- LSP Inlay Hints
		LspInlayHint = { fg = colors.comment, bg = colors.bg_dark },

		-- Diagnostics
		DiagnosticError = { fg = colors.error },
		DiagnosticWarn = { fg = colors.warning },
		DiagnosticInfo = { fg = colors.info },
		DiagnosticHint = { fg = colors.hint },
		DiagnosticOk = { fg = colors.green },

		DiagnosticVirtualTextError = { fg = colors.error, bg = colors.bg_dark },
		DiagnosticVirtualTextWarn = { fg = colors.warning, bg = colors.bg_dark },
		DiagnosticVirtualTextInfo = { fg = colors.info, bg = colors.bg_dark },
		DiagnosticVirtualTextHint = { fg = colors.hint, bg = colors.bg_dark },
		DiagnosticVirtualTextOk = { fg = colors.green, bg = colors.bg_dark },

		DiagnosticUnderlineError = { undercurl = true, sp = colors.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = colors.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = colors.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = colors.hint },
		DiagnosticUnderlineOk = { undercurl = true, sp = colors.green },

		DiagnosticFloatingError = { fg = colors.error },
		DiagnosticFloatingWarn = { fg = colors.warning },
		DiagnosticFloatingInfo = { fg = colors.info },
		DiagnosticFloatingHint = { fg = colors.hint },
		DiagnosticFloatingOk = { fg = colors.green },

		DiagnosticSignError = { fg = colors.error },
		DiagnosticSignWarn = { fg = colors.warning },
		DiagnosticSignInfo = { fg = colors.info },
		DiagnosticSignHint = { fg = colors.hint },
		DiagnosticSignOk = { fg = colors.green },

		-- Deprecated and Unnecessary
		DiagnosticDeprecated = { fg = colors.comment, strikethrough = true },
		DiagnosticUnnecessary = { fg = colors.comment },

		-- LSP Semantic Tokens (standard)
		["@lsp.type.class"] = { link = "@type" },
		["@lsp.type.decorator"] = { link = "@function" },
		["@lsp.type.enum"] = { link = "@type" },
		["@lsp.type.enumMember"] = { link = "@constant" },
		["@lsp.type.function"] = { link = "@function" },
		["@lsp.type.interface"] = { link = "@type" },
		["@lsp.type.macro"] = { link = "@macro" },
		["@lsp.type.method"] = { link = "@function.method" },
		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.property"] = { link = "@property" },
		["@lsp.type.struct"] = { link = "@type" },
		["@lsp.type.type"] = { link = "@type" },
		["@lsp.type.typeParameter"] = { link = "@type" },
		["@lsp.type.variable"] = { link = "@variable" },

		-- LSP Semantic Token Modifiers
		["@lsp.mod.deprecated"] = { link = "DiagnosticDeprecated" },
		["@lsp.mod.readonly"] = { fg = colors.cyan },
		["@lsp.mod.static"] = { fg = colors.orange },
		["@lsp.mod.defaultLibrary"] = { fg = colors.cyan },

		-- LSP Type Modifiers
		["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" },
		["@lsp.typemod.enum.defaultLibrary"] = { link = "@type.builtin" },
		["@lsp.typemod.enumMember.defaultLibrary"] = { link = "@constant.builtin" },
		["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
		["@lsp.typemod.keyword.async"] = { link = "@keyword.coroutine" },
		["@lsp.typemod.macro.defaultLibrary"] = { link = "@function.builtin" },
		["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
		["@lsp.typemod.operator.injected"] = { link = "@operator" },
		["@lsp.typemod.string.injected"] = { link = "@string" },
		["@lsp.typemod.type.defaultLibrary"] = { link = "@type.builtin" },
		["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
		["@lsp.typemod.variable.injected"] = { link = "@variable" },
		["@lsp.typemod.variable.readonly"] = { link = "@constant" },

		-- Language specific LSP tokens
		-- Rust
		["@lsp.type.selfKeyword.rust"] = { fg = colors.red },
		["@lsp.typemod.enum.library.rust"] = { link = "@type.builtin" },

		-- TypeScript/JavaScript
		["@lsp.type.namespace.typescript"] = { link = "@module" },
		["@lsp.type.namespace.typescriptreact"] = { link = "@module" },

		-- Python
		["@lsp.type.namespace.python"] = { link = "@module" },

		-- C/C++
		["@lsp.type.namespace.c"] = { link = "@module" },
		["@lsp.type.namespace.cpp"] = { link = "@module" },
	}

	return highlights
end

return M
