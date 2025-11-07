-- UNSC Light - Clean UNSC facilities, daytime operations, tactical displays
-- Color Theory: Analogous (Green-dominant with blue-green and yellow-green)
-- Temperature: Cool-neutral (professional, clean military)
-- Contrast: High contrast dark on light (WCAG AAA - 10:1+)
local palette = {
	-- Base colors (60% - Clean facility lighting)
	-- Professional military aesthetic with subtle green cast
	base = "#f0f3f0", -- Clean facility white with green hint
	mantle = "#e8ebe8",
	crust = "#e0e3e0",

	-- Surface colors (subtle depth)
	surface0 = "#d8dbd8",
	surface1 = "#b8c4b8", -- Darker for better selection visibility
	surface2 = "#c8cbc8",

	-- Overlay colors (30% - Mid-tones)
	overlay0 = "#b8bbb8",
	overlay1 = "#a3a6a3",
	overlay2 = "#8e918e",

	-- Text colors (High contrast - 12:1+ for maximum readability)
	text = "#131613", -- Near-black with green hint
	subtext1 = "#252925",
	subtext0 = "#373c37",

	-- Accent colors (10% - Tactical elements)
	-- Analogous harmony around olive green
	green = "#628c1a", -- Olive drab (UNSC PRIMARY)
	teal = "#2a7d78", -- Tactical cyan (shields)
	sapphire = "#3d7aa3", -- Strong tactical blue

	blue = "#4678a0", -- Medium tactical blue
	sky = "#568eaf", -- Light tactical
	lavender = "#6e8aa8", -- Blue-gray

	-- Alert spectrum (organized by severity)
	mauve = "#7d6fa3", -- Motion tracker
	pink = "#a36f8e", -- Friendly IFF
	flamingo = "#b87f7f", -- Neutral IFF
	rosewater = "#c89090",

	yellow = "#c4a020", -- Gold (achievements)
	peach = "#d4821a", -- Shield warning
	orange = "#e87000", -- Standard warning
	maroon = "#a82828", -- Heavy damage
	red = "#d03030", -- Critical alert

	-- Semantic colors
	error = "#d03030",
	warning = "#e87000",
	hint = "#2a7d78",
	info = "#4678a0",
	ok = "#628c1a",
}

return palette
