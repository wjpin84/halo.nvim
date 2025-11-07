-- Banished Light - Desert warfare, daylight operations, brutal aesthetics
-- Color Theory: Split-complementary (Red dominant + Blue-green + Yellow-green)
-- Temperature: Warm (aggressive but controlled)
-- Contrast: High contrast dark text on light (WCAG AAA - 7:1+)
local palette = {
	-- Base colors (60% - Industrial concrete aesthetic)
	-- War-torn concrete with warm gray tones (Banished industrial)
	base = "#f2eeea", -- Warm concrete (industrial metal & stone)
	mantle = "#eae6e2",
	crust = "#e2ded9",

	-- Surface colors (industrial gray tones)
	surface0 = "#d6d2ce",
	surface1 = "#ccc8c4",
	surface2 = "#c2beba",

	-- Badge/panel colors (warm tan/beige for highlights)
	badge = "#ede4c8", -- Warm tan badge background (desert sand)

	-- Overlay colors (30% - Medium industrial grays)
	overlay0 = "#aea9a5",
	overlay1 = "#938e8a",
	overlay2 = "#78736f",

	-- Text colors (High contrast - 10:1+ for AAA)
	text = "#140a0a", -- Near-black with warmth
	subtext1 = "#2b1414",
	subtext0 = "#42201e",

	-- Accent colors (10% - Cool balance against warm base)
	green = "#467a1f", -- Rich green (scavenged tech)
	teal = "#1a7a68", -- Strong teal (complementary balance)
	sapphire = "#1f5f8a", -- Deep blue (shields)

	blue = "#2d5f9a", -- Medium blue (gravity weapons)
	sky = "#3d70aa", -- Lighter blue
	lavender = "#4d6aaa", -- Blue-purple

	mauve = "#6d4f9a", -- Rich purple (elite tech)
	pink = "#8a3f68", -- Deep pink (plasma)
	flamingo = "#9a3848", -- Deep coral (war paint)
	rosewater = "#aa485a",

	-- Warm accents (Banished signature - strategic use)
	red = "#d61a1a", -- Bold red (PRIMARY - Banished identity)
	maroon = "#a80000", -- Deep blood red
	peach = "#c63a0a", -- Deep orange-red (incendiary)
	yellow = "#9a7000", -- Rich amber (explosions)
	orange = "#e03000", -- Strong orange (brute weapons)

	-- Semantic colors
	error = "#d61a1a",
	warning = "#e03000",
	hint = "#1a7a68",
	info = "#2d5f9a",
	ok = "#467a1f",
}

return palette
