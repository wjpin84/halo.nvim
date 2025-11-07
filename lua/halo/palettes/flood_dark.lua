-- Flood Dark - Parasitic infection, organic corruption, biomechanical horror
-- Color Theory: Analogous (Yellow-green dominant with greens and yellows)
-- Temperature: Warm-neutral (unsettling, diseased, organic)
-- Contrast: Medium-high contrast for unsettling readability (WCAG AA)
local palette = {
	-- Base colors (60% - Diseased organic darkness)
	-- Corrupted flesh and rotting biomass aesthetic
	base = "#282828", -- Gruvbox dark base
	mantle = "#1d2021",
	crust = "#32302f",

	-- Surface colors (layers of corruption)
	surface0 = "#32302f",
	surface1 = "#3c3836",
	surface2 = "#504945",

	-- Overlay colors (30% - Spreading infection)
	overlay0 = "#665c54",
	overlay1 = "#7c6f64",
	overlay2 = "#928374",

	-- Text colors (Spore-lit clarity - 7:1+ contrast)
	text = "#ebdbb2", -- Gruvbox text
	subtext1 = "#d5c4a1",
	subtext0 = "#bdae93",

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
	rosewater = "#e6bdb3",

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
