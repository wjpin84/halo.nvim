-- Forerunner Dark - Ancient installations, 343 Guilty Spark, Halo rings
-- Color Theory: Triadic (Blue-dominant + Orange + Green)
-- Temperature: Cool with strategic warm accents (ancient, technological, precise)
-- Contrast: High contrast for ancient displays (WCAG AA+)
local palette = {
	-- Base colors (60% - Ancient facility blues)
	-- Cold metal surfaces with cyan technological glow
	base = "#13171e", -- Deep blue-black (ancient facility)
	mantle = "#0f1318",
	crust = "#0a0e13",

	-- Surface colors (Forerunner alloy layers)
	surface0 = "#1b2128",
	surface1 = "#232b32",
	surface2 = "#2b353c",

	-- Overlay colors (30% - Holographic interfaces)
	overlay0 = "#374149",
	overlay1 = "#424d55",
	overlay2 = "#4d5961",

	-- Text colors (Ancient glyph clarity - 9:1+ contrast)
	text = "#e3f0f8", -- Bright cyan-white (Forerunner displays)
	subtext1 = "#c8dde8",
	subtext0 = "#accad8",

	-- Accent colors (10% - Triadic harmony)
	-- Blue (primary), Orange (343 Guilty Spark), Green (Sentinels)
	green = "#5fc75f", -- Sentinel beam (triadic accent)
	teal = "#4db8b8", -- Installation cyan (analogous to blue)
	sapphire = "#5fb3e0", -- Light bridge

	blue = "#73b8f0", -- Forerunner blue (PRIMARY - dominant)
	sky = "#8dc8ff", -- Bright tech glow
	lavender = "#a3c0f0", -- Shield technology

	mauve = "#b8a8e0", -- Ancient purple glyphs
	pink = "#d8a8c8", -- Monitor accent pink
	flamingo = "#e8a8a8", -- Warm sentinel chassis
	rosewater = "#f0b8b8",

	-- Warm accents (343 Guilty Spark orange - triadic)
	yellow = "#f0d860", -- Warning glyphs
	peach = "#f0a860", -- Monitor glow
	orange = "#ff9030", -- 343 Guilty Spark (ICONIC - triadic accent)
	maroon = "#c84848", -- Structure damage
	red = "#eb5f5f", -- Critical system failure

	-- Semantic colors (ancient precision)
	error = "#eb5f5f",
	warning = "#ff9030",
	hint = "#4db8b8",
	info = "#73b8f0",
	ok = "#5fc75f",
}

return palette
