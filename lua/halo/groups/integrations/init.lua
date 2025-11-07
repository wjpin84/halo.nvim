local M = {}

function M.get(colors, config)
	local theme = {}

	-- Default integrations to always load
	local default_integrations = {
		"cmp",
		"gitsigns",
		"telescope",
		"treesitter",
		"native_lsp",
		"snacks",
		"opencode",
	}

	-- Color alias mapping for integrations
	local function with_aliases(col)
		local c = vim.tbl_extend("force", {}, col)
		local function set(k, v)
			if c[k] == nil then
				c[k] = v
			end
		end
		set("fg", col.text)
		set("bg", col.base)
		set("bg_float", col.surface0)
		set("bg_dark", col.surface1)
		set("bg_highlight", col.surface1)
		set("bg_sidebar", col.mantle)
		set("border", col.overlay2)
		set("comment", col.overlay1)
		set("cyan", col.teal)
		set("purple", col.mauve)
		set("magenta", col.pink)
		return c
	end

	-- Function to safely load an integration
	local function load_integration(name)
		local ok, integration = pcall(require, "halo.groups.integrations." .. name)
		if ok and integration.get then
			return integration.get(with_aliases(colors), config)
		end
		return {}
	end

	-- Load default integrations
	if config.default_integrations then
		for _, name in ipairs(default_integrations) do
			local integration_theme = load_integration(name)
			theme = vim.tbl_deep_extend("force", theme, integration_theme)
		end
	end

	-- Load custom integrations specified in config
	if config.integrations then
		for integration_name, enabled in pairs(config.integrations) do
			if enabled then
				local integration_theme = load_integration(integration_name)
				theme = vim.tbl_deep_extend("force", theme, integration_theme)
			end
		end
	end

	return theme
end

return M
