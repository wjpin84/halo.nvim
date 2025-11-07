-- UNSC Dark - Military greens, MJOLNIR HUD, tactical displays
-- Color Theory: Analogous (Green-dominant with blue-green and yellow-green)
-- Temperature: Cool-neutral (professional, military)
-- Contrast: High contrast for tactical readability (WCAG AA+)
local palette = {
	-- Base colors (60% - Dominant cool dark grays with green tint)
	-- Military bunker aesthetic - desaturated for professionalism
	base = "#0C1117", -- Neutral dark with subtle green
	mantle = "#111821",
	crust = "#0A0D0B",

	-- Surface colors (tactical depth)
	surface0 = "#181E18",
	surface1 = "#232A23",
	surface2 = "#2E352E",

	-- Overlay colors (30% - HUD overlays)
	overlay0 = "#394239",
	overlay1 = "#444B44",
	overlay2 = "#505750",

	-- Text colors (High contrast - 8:1+ for HUD clarity)
	text = "#C7D1DA", -- Bright HUD green-white
	subtext1 = "#AFBFB0",
	subtext0 = "#8FA293",

	-- Accent colors (10% - Tactical HUD elements)
	-- Using analogous harmony around olive/green
	green = "#73a82d", -- Olive drab (UNSC PRIMARY signature)
	teal = "#36A3A0", -- Tactical cyan (shields/friendly)
	sapphire = "#5090B8", -- Shield energy

	blue = "#5A8DB3", -- Medium tactical blue
	sky = "#70A3C4", -- Light tactical
	lavender = "#8fa8bf", -- Neutral blue-gray

	-- Warning spectrum (yellow-orange-red for alerts)
	mauve = "#a38fb8", -- Motion tracker purple
	pink = "#bf8fa8", -- Friendly IFF
	flamingo = "#d49f9f", -- Neutral IFF
	rosewater = "#e0b3b3",

	yellow = "#c4a020", -- Gold (objectives/achievements)
	peach = "#f0a060", -- Shield warning (orange-yellow)
	orange = "#ff8c1a", -- Standard warning
	maroon = "#8F2B2B", -- Heavy damage
	red = "#e84545", -- Critical alert (HIGH PRIORITY)

	-- Semantic colors (tactical precision)
	error = "#e84545",
	warning = "#ff8c1a",
	hint = "#36A3A0",
	info = "#5090B8",
	ok = "#73a82d",
}

return palette
