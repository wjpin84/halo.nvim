-- Covenant Dark - Plasma weapons, energy shields, sacred architecture
-- Color Theory: Complementary (Purple-dominant with yellow-green accents)
-- Temperature: Cool with warm accents (alien, mystical, technological)
-- Contrast: High contrast for holographic displays (WCAG AA+)
local palette = {
	-- Base colors (60% - Dominant cool purple-blacks)
	-- Alien ship interior - mystical and technological
	base = "#232136", -- Rosé Pine Moon base
	mantle = "#2a273f",
	crust = "#393552",

	-- Surface colors (layers of alien technology)
	surface0 = "#2a273f",
	surface1 = "#44415a",
	surface2 = "#56526e",

	-- Overlay colors (30% - Energy shimmer layers)
	overlay0 = "#6e6a86",
	overlay1 = "#908caa",
	overlay2 = "#393552",

	-- Text colors (Holographic clarity - 8:1+ contrast)
	text = "#e0def4", -- Rosé Pine text
	subtext1 = "#908caa",
	subtext0 = "#6e6a86",

	-- Accent colors (10% - Plasma energy spectrum)
	-- Complementary yellow-green for visual interest
	green = "#95b1ac", -- Leaf
	teal = "#9ccfd8", -- Foam
	sapphire = "#3e8fb0", -- Pine

	blue = "#9ccfd8", -- Foam
	sky = "#95b1ac", -- Leaf-light
	lavender = "#c4a7e7", -- Iris

	-- Purple spectrum (Covenant PRIMARY identity)
	mauve = "#c4a7e7", -- Iris (Covenant purple)
	pink = "#ea9a97", -- Rose
	flamingo = "#ebbcba", -- Rose (light)
	rosewater = "#ffaaba",

	-- Warm plasma spectrum (energy weapons)
	red = "#eb6f92", -- Love
	maroon = "#c44545", -- Heavy plasma
	peach = "#f6c177", -- Gold
	yellow = "#f6c177", -- Gold
	orange = "#f6c177", -- Gold-alt

	-- Semantic colors (alien precision)
	error = "#eb6f92",
	warning = "#f6c177",
	hint = "#c4a7e7",
	info = "#9ccfd8",
	ok = "#95b1ac",
}

return palette
