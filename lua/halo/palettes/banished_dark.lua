-- Banished Dark - War paint, aggressive energy, brutal aesthetics
-- Color Theory: Split-complementary (Red dominant + Blue-green + Yellow-green)
-- Temperature: Warm (aggressive, hostile)
-- Contrast: High contrast for readability (WCAG AA+)
local palette = {
	-- Base colors (60% - Dominant dark red-grays)
	-- Using desaturated reds to avoid eye strain while maintaining theme
	base = "#1a1214", -- Neutral dark with slight red tint
	mantle = "#141010",
	crust = "#0f0b0c",

	-- Surface colors (building visual hierarchy)
	surface0 = "#261a1c",
	surface1 = "#322023",
	surface2 = "#3e262a",

	-- Overlay colors (30% - Secondary warm grays)
	overlay0 = "#4f3338",
	overlay1 = "#5d3d42",
	overlay2 = "#6b474c",

	-- Text colors (High contrast - 7:1+ ratio for accessibility)
	text = "#f5eaea", -- Near-white with warmth
	subtext1 = "#d9c8c8",
	subtext0 = "#bda8a8",

	-- Accent colors (10% - Strategic pops of color)
	-- Cool accents for balance against warm base
	green = "#7fcc5c", -- Vibrant scavenged tech (yellow-green)
	teal = "#4db899", -- Strong contrast teal (complementary to red)
	sapphire = "#5ca3d6", -- Cool blue for shields

	blue = "#7aa8e8", -- Medium blue (gravity weapons)
	sky = "#94bff5", -- Light sky blue
	lavender = "#a8b8f0", -- Soft lavender

	mauve = "#c799e6", -- Purple (captive elite tech)
	pink = "#e688b8", -- Hot pink (plasma traces)
	flamingo = "#ff7a8a", -- Coral (war paint accent)
	rosewater = "#ffadba",

	-- Warm accents (Banished signature - 10% strategic use)
	red = "#d42a2a", -- Pure aggressive red (PRIMARY - Banished identity)
	maroon = "#d62828", -- Deep blood red
	peach = "#ff8555", -- Hot orange-red (incendiary)
	yellow = "#ffbb33", -- Warm yellow (explosions)
	orange = "#ff6b2b", -- Vibrant orange (brute weapons)

	-- Semantic colors (using established accents)
	error = "#ff4444",
	warning = "#ff6b2b",
	hint = "#4db899",
	info = "#7aa8e8",
	ok = "#7fcc5c",
}

return palette
