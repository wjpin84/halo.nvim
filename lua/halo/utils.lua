local M = {}

-- Convert hex to RGB
function M.hex_to_rgb(hex)
	hex = hex:gsub("#", "")
	return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

-- Convert RGB to hex
function M.rgb_to_hex(r, g, b)
	return string.format("#%02x%02x%02x", r, g, b)
end

-- Darken a color by a percentage (0-1)
function M.darken(hex, amount)
	local r, g, b = M.hex_to_rgb(hex)
	r = math.max(0, math.floor(r * (1 - amount)))
	g = math.max(0, math.floor(g * (1 - amount)))
	b = math.max(0, math.floor(b * (1 - amount)))
	return M.rgb_to_hex(r, g, b)
end

-- Lighten a color by a percentage (0-1)
function M.lighten(hex, amount)
	local r, g, b = M.hex_to_rgb(hex)
	r = math.min(255, math.floor(r + (255 - r) * amount))
	g = math.min(255, math.floor(g + (255 - g) * amount))
	b = math.min(255, math.floor(b + (255 - b) * amount))
	return M.rgb_to_hex(r, g, b)
end

-- Blend two colors by a percentage (0-1, where 0 is color1 and 1 is color2)
function M.blend(hex1, hex2, amount)
	local r1, g1, b1 = M.hex_to_rgb(hex1)
	local r2, g2, b2 = M.hex_to_rgb(hex2)
	local r = math.floor(r1 + (r2 - r1) * amount)
	local g = math.floor(g1 + (g2 - g1) * amount)
	local b = math.floor(b1 + (b2 - b1) * amount)
	return M.rgb_to_hex(r, g, b)
end

-- Vary color based on background (useful for light/dark mode)
function M.vary_color(colors)
	local background = vim.o.background
	if background == "light" and colors.light then
		return colors.light
	elseif background == "dark" and colors.dark then
		return colors.dark
	end
	return colors.dark or colors.light or colors[1]
end

-- Apply styles to highlight group
function M.apply_styles(styles, config)
	local result = {}

	if config.no_italic then
		styles = vim.tbl_filter(function(style)
			return style ~= "italic"
		end, styles)
	end

	if config.no_bold then
		styles = vim.tbl_filter(function(style)
			return style ~= "bold"
		end, styles)
	end

	if config.no_underline then
		styles = vim.tbl_filter(function(style)
			return style ~= "underline"
		end, styles)
	end

	for _, style in ipairs(styles) do
		result[style] = true
	end

	return result
end

-- Merge highlight groups
function M.merge_highlights(base, custom)
	return vim.tbl_deep_extend("force", base, custom or {})
end

return M
