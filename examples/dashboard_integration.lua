-- Example Dashboard Integration for Halo.nvim Theme-Specific Headers
-- This file demonstrates how to integrate Halo headers with popular dashboard plugins

local M = {}

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Alpha.nvim Integration                                              │
-- └─────────────────────────────────────────────────────────────────────┘

function M.setup_alpha()
	local alpha = require("alpha")
	local dashboard = require("alpha.themes.dashboard")

	-- Get the current theme header
	local headers = require("halo.headers")
	local header = headers.get_current()

	-- Set the header
	dashboard.section.header.val = header

	-- Example buttons configuration
	dashboard.section.buttons.val = {
		dashboard.button("f", "  Find file", ":Telescope find_files <CR>"),
		dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
		dashboard.button("r", "  Recently used files", ":Telescope oldfiles <CR>"),
		dashboard.button("t", "  Find text", ":Telescope live_grep <CR>"),
		dashboard.button("c", "  Configuration", ":e $MYVIMRC <CR>"),
		dashboard.button("q", "  Quit Neovim", ":qa<CR>"),
	}

	-- Optional: Add footer
	local function footer()
		return "⚔️  Finish the Fight"
	end

	dashboard.section.footer.val = footer()

	alpha.setup(dashboard.opts)

	-- Auto-update header when colorscheme changes
	vim.api.nvim_create_autocmd("ColorScheme", {
		pattern = "halo",
		callback = function()
			local new_header = headers.get_current()
			dashboard.section.header.val = new_header
			alpha.setup(dashboard.opts)
		end,
	})
end

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Dashboard.nvim Integration                                          │
-- └─────────────────────────────────────────────────────────────────────┘

function M.setup_dashboard()
	local db = require("dashboard")

	-- Get the current theme header
	local headers = require("halo.headers")
	local header = headers.get_current()

	db.setup({
		theme = "doom",
		config = {
			header = header,
			center = {
				{
					icon = "  ",
					desc = "Find File                           ",
					action = "Telescope find_files",
					key = "f",
				},
				{
					icon = "  ",
					desc = "Recently opened files               ",
					action = "Telescope oldfiles",
					key = "r",
				},
				{
					icon = "  ",
					desc = "Find Word                           ",
					action = "Telescope live_grep",
					key = "w",
				},
				{
					icon = "  ",
					desc = "New File                            ",
					action = "enew",
					key = "n",
				},
			},
			footer = { "⚔️  Finish the Fight" },
		},
	})

	-- Auto-update header when colorscheme changes
	vim.api.nvim_create_autocmd("ColorScheme", {
		pattern = "halo",
		callback = function()
			local new_header = headers.get_current()
			db.setup({
				theme = "doom",
				config = {
					header = new_header,
				},
			})
		end,
	})
end

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Snacks.nvim Dashboard Integration                                   │
-- └─────────────────────────────────────────────────────────────────────┘

function M.setup_snacks()
	local headers = require("halo.headers")
	local header = headers.get_current()

	require("snacks").setup({
		dashboard = {
			sections = {
				{ section = "header", padding = 1 },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
			preset = {
				header = table.concat(header, "\n"),
			},
		},
	})
end

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Mini.starter Integration                                            │
-- └─────────────────────────────────────────────────────────────────────┘

function M.setup_mini_starter()
	local starter = require("mini.starter")
	local headers = require("halo.headers")
	local header = headers.get_current()

	starter.setup({
		header = table.concat(header, "\n"),
		items = {
			starter.sections.telescope(),
			starter.sections.recent_files(5, false, false),
			starter.sections.builtin_actions(),
		},
		footer = "⚔️  Finish the Fight",
	})

	-- Auto-update header when colorscheme changes
	vim.api.nvim_create_autocmd("ColorScheme", {
		pattern = "halo",
		callback = function()
			local new_header = headers.get_current()
			starter.setup({
				header = table.concat(new_header, "\n"),
			})
		end,
	})
end

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Custom Header Override Example                                      │
-- └─────────────────────────────────────────────────────────────────────┘

M.example_custom_config = function()
	require("halo").setup({
		variant = "covenant-dark",
		dashboard_headers = {
			enabled = true,
			-- Override specific theme headers with custom ASCII art
			custom_headers = {
				["unsc-dark"] = {
					"",
					"  My Custom UNSC Header",
					"  ════════════════════",
					"",
				},
				-- You can override any theme
				["covenant-dark"] = {
					"",
					"  Custom Covenant Logo",
					"",
				},
			},
		},
	})
end

-- ┌─────────────────────────────────────────────────────────────────────┐
-- │ Preview All Headers (Useful for testing)                            │
-- └─────────────────────────────────────────────────────────────────────┘

function M.preview_all_headers()
	local headers = require("halo.headers")
	local all_headers = headers.get_all_headers()

	local buf = vim.api.nvim_create_buf(false, true)
	local lines = {}

	for variant, header in pairs(all_headers) do
		table.insert(lines, "")
		table.insert(lines, "═══════════════════════════════════════════════════")
		table.insert(lines, "Theme: " .. variant)
		table.insert(lines, "═══════════════════════════════════════════════════")
		for _, line in ipairs(header) do
			table.insert(lines, line)
		end
		table.insert(lines, "")
	end

	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.api.nvim_buf_set_option(buf, "modifiable", false)
	vim.api.nvim_buf_set_option(buf, "buftype", "nofile")
	vim.api.nvim_win_set_buf(0, buf)
end

return M
