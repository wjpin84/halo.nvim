-- Forerunner Light - Ancient installations in daylight, external architecture, Halo surface
-- Color Theory: Triadic (Blue-dominant + Orange + Green)
-- Temperature: Cool with strategic warm accents (ancient, precise, clean)
-- Contrast: High contrast dark on light (WCAG AAA - 10:1+)
local palette = {
	-- Base colors (60% - Ancient metal in sunlight)
	-- Cool metallic surfaces with cyan cast
	base = "#eff3f8", -- Light blue-gray metal (Forerunner exterior)
	mantle = "#e7ebf0",
	crust = "#dfe3e8",

	-- Surface colors (subtle metallic layers)
	surface0 = "#d7dbe0",
	surface1 = "#cfd3d8",
	surface2 = "#c7cbd0",

	-- Overlay colors (30% - Architectural depth)
	overlay0 = "#b7bbc0",
	overlay1 = "#9ca5ae",
	overlay2 = "#818f9c",

	-- Text colors (Ancient precision - 13:1+ contrast)
	text = "#0f1318", -- Near-black with blue hint
	subtext1 = "#1f2833",
	subtext0 = "#2f3d48",

	-- Accent colors (10% - Triadic harmony)
	-- Blue (primary), Orange (343), Green (Sentinels)
	green = "#3d9a3d", -- Sentinel beam (triadic)
	teal = "#2a8e8e", -- Installation cyan
	sapphire = "#3d88ba", -- Light bridge

	blue = "#4888c4", -- Forerunner blue (PRIMARY)
	sky = "#5c9ad4", -- Bright tech
	lavender = "#7090c4", -- Shield tech

	mauve = "#8878ba", -- Ancient glyphs
	pink = "#a878a8", -- Monitor accent
	flamingo = "#ba7878", -- Sentinel chassis
	rosewater = "#c88888",

	-- Warm accents (343 Guilty Spark - triadic)
	yellow = "#c4a820", -- Warning glyphs
	peach = "#cf821a", -- Monitor glow
	orange = "#e87020", -- 343 Guilty Spark (ICONIC - triadic)
	maroon = "#a82828", -- Structure damage
	red = "#c73838", -- Critical system

	-- Semantic colors
	error = "#c73838",
	warning = "#e87020",
	hint = "#2a8e8e",
	info = "#4888c4",
	ok = "#3d9a3d",
}

return palette
