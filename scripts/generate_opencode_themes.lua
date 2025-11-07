#!/usr/bin/env lua

-- Script to generate OpenCode JSON theme files for all Halo variants
-- Run from the root of the halo.nvim repository

package.path = package.path .. ";./lua/?.lua;./lua/?/init.lua"

local opencode_generator = require("halo.extra.opencode")
local palette_loader = require("halo.palettes")

-- Ensure output directory exists
local output_dir = "./extras/opencode"
os.execute("mkdir -p " .. output_dir)

-- All Halo variants
local variants = {
	"unsc-dark",
	"unsc-light",
	"covenant-dark",
	"covenant-light",
	"forerunner-dark",
	"forerunner-light",
	"banished-dark",
	"banished-light",
	"flood-dark",
	"flood-light",
}

print("Generating OpenCode JSON theme files for Halo.nvim...")
print("Output directory: " .. output_dir)
print("")

local success_count = 0
local error_count = 0

for _, variant in ipairs(variants) do
	local output_file = string.format("%s/halo_%s.json", output_dir, variant:gsub("%-", "_"))

	print(string.format("Generating %s...", variant))

	-- Load the palette for this variant
	local ok, palette = pcall(palette_loader.get_palette, variant)

	if ok and palette then
		-- Generate the JSON theme
		local json_theme = opencode_generator.generate(palette)

		-- Write to file
		local file = io.open(output_file, "w")
		if file then
			file:write(json_theme)
			file:close()
			print(string.format("  ✓ Created: %s", output_file))
			success_count = success_count + 1
		else
			print(string.format("  ✗ Error: Could not write to %s", output_file))
			error_count = error_count + 1
		end
	else
		print(string.format("  ✗ Error: Could not load palette for %s", variant))
		print(string.format("     Reason: %s", palette or "unknown"))
		error_count = error_count + 1
	end

	print("")
end

print("──────────────────────────────────────")
print(string.format("Generation complete!"))
print(string.format("  Success: %d", success_count))
print(string.format("  Errors:  %d", error_count))
print("──────────────────────────────────────")
