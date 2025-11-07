local M = {}

-- Helper function to create cursor preset for reactive.nvim
-- This changes the cursor color based on the current mode
function M.cursor(name, palette)
	return {
		name = name,
		init = function()
			vim.opt.guicursor:append("a:ReactiveCursor")
		end,
		modes = {
			-- Normal mode - use yellow (tactical/awareness)
			n = {
				hl = {
					ReactiveCursor = { bg = palette.yellow },
				},
			},
			-- Insert mode - use teal/cyan (active input)
			i = {
				hl = {
					ReactiveCursor = { bg = palette.teal },
				},
			},
			-- Operator-pending mode with specific operator colors
			no = {
				operators = {
					-- Delete operator - red (destructive)
					d = {
						hl = {
							ReactiveCursor = { bg = palette.red },
						},
					},
					-- Yank operator - orange/peach (copy action)
					y = {
						hl = {
							ReactiveCursor = { bg = palette.peach },
						},
					},
					-- Change operator - blue (modification)
					c = {
						hl = {
							ReactiveCursor = { bg = palette.blue },
						},
					},
				},
			},
			-- Replace mode - sapphire (active replacement)
			R = {
				hl = {
					ReactiveCursor = { bg = palette.sapphire },
				},
			},
			-- Visual mode - mauve/purple (selection)
			[{ "v", "V", "\x16" }] = {
				hl = {
					ReactiveCursor = { bg = palette.mauve },
				},
			},
			-- Select mode - pink (special selection)
			[{ "s", "S", "\x13" }] = {
				hl = {
					ReactiveCursor = { bg = palette.pink },
				},
			},
		},
	}
end

-- Helper function to create cursorline preset for reactive.nvim
-- This changes the cursorline background based on the current mode
function M.cursorline(name, palette)
	local darken = require("halo.utils").darken

	return {
		name = name,
		static = {
			winhl = {
				-- Inactive windows - darkened surface
				inactive = {
					CursorLine = { bg = darken(palette.surface0, 0.15) },
					CursorLineNr = { bg = darken(palette.surface0, 0.15) },
				},
			},
		},
		modes = {
			-- Insert mode - teal tint (active input)
			i = {
				winhl = {
					CursorLine = { bg = darken(palette.sky, 0.4) },
					CursorLineNr = { bg = darken(palette.sky, 0.4) },
				},
			},
			-- Normal mode - standard surface
			n = {
				winhl = {
					CursorLine = { bg = palette.surface0 },
					CursorLineNr = { bg = palette.surface0 },
				},
			},
			-- Operator-pending mode with specific operator colors
			no = {
				operators = {
					-- Case change operators - gray
					[{ "gu", "gU", "g~", "~" }] = {
						winhl = {
							CursorLine = { bg = palette.surface2 },
							CursorLineNr = { bg = palette.surface2 },
						},
					},
					-- Delete operator - red tint (destructive)
					d = {
						winhl = {
							CursorLine = { bg = darken(palette.red, 0.4) },
							CursorLineNr = { bg = darken(palette.red, 0.4) },
						},
					},
					-- Yank operator - orange/peach tint (copy action)
					y = {
						winhl = {
							CursorLine = { bg = darken(palette.peach, 0.3) },
							CursorLineNr = { bg = darken(palette.peach, 0.3) },
						},
					},
					-- Change operator - blue tint (modification)
					c = {
						winhl = {
							CursorLine = { bg = darken(palette.blue, 0.4) },
							CursorLineNr = { bg = darken(palette.blue, 0.4) },
						},
					},
				},
			},
			-- Replace mode - sapphire tint (active replacement)
			R = {
				winhl = {
					CursorLine = { bg = darken(palette.sapphire, 0.4) },
					CursorLineNr = { bg = darken(palette.sapphire, 0.4) },
				},
			},
			-- Visual mode - mauve/purple tint (selection)
			[{ "v", "V", "\x16" }] = {
				winhl = {
					Visual = { bg = darken(palette.mauve, 0.4) },
				},
			},
			-- Select mode - pink tint (special selection)
			[{ "s", "S", "\x13" }] = {
				winhl = {
					Visual = { bg = darken(palette.pink, 0.4) },
				},
			},
		},
	}
end

return M
