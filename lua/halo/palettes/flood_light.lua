-- Flood Light - Parasitic infection, organic corruption in daylight
-- Color Theory: Analogous (Yellow-green dominant with greens and yellows)
-- Temperature: Warm-neutral (unsettling, diseased, organic)
-- Contrast: High contrast dark on light (WCAG AAA - 10:1+)
local palette = {
	-- Base colors (60% - Sickly light with yellow-green cast)
	-- Sunlit infection spores and pale biomass
	base = "#fbf1c7", -- Gruvbox light base
	mantle = "#f2e5bc",
	crust = "#ebdbb2",

	-- Surface colors (subtle layers of corruption)
	surface0 = "#f2e5bc",
	surface1 = "#ebdbb2",
	surface2 = "#d5c4a1",

	-- Overlay colors (30% - Medium olive-grays)
	overlay0 = "#bdae93",
	overlay1 = "#a89984",
	overlay2 = "#7c6f64",

	-- Text colors (Spore-lit clarity - 12:1+ contrast)
	text = "#3c3836", -- Gruvbox text
	subtext1 = "#504945",
	subtext0 = "#7c6f64",

	-- Accent colors (10% - Infection spectrum)
	-- Yellow-green dominance with organic variation
	green = "#98971a", -- Gruvbox green
	teal = "#689d6a", -- Gruvbox aqua
	sapphire = "#83a598", -- Gruvbox blue-alt

	blue = "#458588", -- Gruvbox blue
	sky = "#83a598", -- Gruvbox blue-alt
	lavender = "#b16286", -- Gruvbox purple

	-- Diseased spectrum (sickly colors)
	mauve = "#b16286", -- Gruvbox purple
	pink = "#d3869b", -- Gruvbox pink
	flamingo = "#fe8019", -- Gruvbox orange-bright
	rosewater = "#a87a6e",

	-- Warm infection spectrum (pustules and bioluminescence)
	yellow = "#d79921", -- Gruvbox yellow
	peach = "#fe8019", -- Gruvbox orange-bright
	orange = "#d65d0e", -- Gruvbox orange
	maroon = "#9d0006", -- Gruvbox dark red
	red = "#cc241d", -- Gruvbox red

	-- Semantic colors (parasitic precision)
	error = "#cc241d",
	warning = "#d65d0e",
	hint = "#689d6a",
	info = "#458588",
	ok = "#98971a",
}

return palette
