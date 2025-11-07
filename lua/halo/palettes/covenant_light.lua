-- Covenant Light - High Charity daylight, sacred architecture, holographic chambers
-- Color Theory: Complementary (Purple-dominant with yellow-green accents)
-- Temperature: Cool with warm accents (mystical, technological)
-- Contrast: High contrast dark on light (WCAG AAA target ~10:1)

local palette = {
	-- Base colors (60% - Sacred light architecture with lavender tint)
	-- Less bright white; softly saturated light purple background
	base = "#e9e3ff", -- soft lavender base
	mantle = "#e3dcfb", -- float/status backgrounds
	crust = "#d8cff6", -- subtle framing surfaces

	-- Surface colors (subtle layering with cohesive purple hue)
	surface0 = "#e6e0ff",
	surface1 = "#d9d3f2",
	surface2 = "#c9c3e6",

	-- Overlay colors (30% - Mid-tones leaning cool purple-gray)
	overlay0 = "#8a84a8",
	overlay1 = "#756fa0",
	overlay2 = "#6b6792",

	-- Text colors (Deep indigo-purple for strong readability)
	text = "#2f2a55",
	subtext1 = "#4a456e",
	subtext0 = "#5d5980",

	-- Accent colors (10% - Plasma energy and shields)
	-- Complementary yellow-green for balance against purple base
	green = "#6e9a72",
	teal = "#4ea0a8",
	sapphire = "#2d6f9e",

	blue = "#4ea0a8",
	sky = "#88bfb1",
	lavender = "#9b8ae6",

	-- Purple spectrum (Covenant PRIMARY identity)
	mauve = "#7e6bd1",
	pink = "#c874b8",
	flamingo = "#b55f8f",
	rosewater = "#d870a8",

	-- Warm plasma spectrum (high-energy highlights)
	red = "#c05a7a",
	maroon = "#a3263a",
	peach = "#e68a5a",
	yellow = "#d9a83f",
	orange = "#e2743a",

	-- Semantic colors
	error = "#c05a7a",
	warning = "#d9a83f",
	hint = "#2d6f9e",
	info = "#4ea0a8",
	ok = "#6e9a72",
}

return palette
