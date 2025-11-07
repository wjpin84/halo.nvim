local M = {}

-- Get palette based on variant name
function M.get_palette(variant)
	if variant == nil or variant == "auto" then
		variant = vim.o.background == "light" and "unsc-light" or "unsc-dark"
	end

	local palette_name = variant:gsub("%-", "_")
	local ok, palette = pcall(require, "halo.palettes." .. palette_name)

	if not ok then
		vim.notify("halo.nvim: Invalid variant '" .. variant .. "', falling back to unsc-dark", vim.log.levels.WARN)
		palette = require("halo.palettes.unsc_dark")
	end

	return palette
end

return M
