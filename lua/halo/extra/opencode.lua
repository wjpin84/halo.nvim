local M = {}

--- Deep copy a table (standalone version without vim dependency)
--- @param orig table
--- @return table
local function deepcopy(orig)
	local orig_type = type(orig)
	local copy
	if orig_type == "table" then
		copy = {}
		for orig_key, orig_value in pairs(orig) do
			copy[deepcopy(orig_key)] = deepcopy(orig_value)
		end
	else
		copy = orig
	end
	return copy
end

--- Get all keys from a table
--- @param t table
--- @return table
local function tbl_keys(t)
	local keys = {}
	for k in pairs(t) do
		table.insert(keys, k)
	end
	return keys
end

--- @param colors table<string, string>
--- @return table<string, string>
local function generate_defs(colors)
	local defs = {}

	local keys = tbl_keys(colors)
	table.sort(keys)
	for _, key in ipairs(keys) do
		local value = colors[key]
		-- Skip keys that start with underscore (metadata) and "none"
		if not key:match("^_") and key ~= "none" then
			if type(value) == "string" then
				defs[key] = value
			elseif type(value) == "table" then
				-- Handle nested tables like git, diff, terminal
				for subkey, subvalue in pairs(value) do
					if type(subvalue) == "string" then
						defs[key .. "_" .. subkey] = subvalue
					end
				end
			end
		end
	end

	return defs
end

--- @param defs table<string, string>
--- @param indent number Number of spaces to indent
--- @return string
local function format_defs_json(defs, indent)
	local defs_lines = {}

	-- Sort keys for consistent output
	local sorted_keys = {}
	for k in pairs(defs) do
		table.insert(sorted_keys, k)
	end
	table.sort(sorted_keys)

	for _, k in ipairs(sorted_keys) do
		table.insert(defs_lines, string.format('%s"%s": "%s"', string.rep(" ", indent), k, defs[k]))
	end

	return table.concat(defs_lines, ",\n")
end

--- Simple string template function
--- @param str string Template string with ${var} placeholders
--- @param vars table Variables to replace
--- @return string
local function template(str, vars)
	return (str:gsub("%$%{([%w_]+)%}", vars))
end

--- @param colors table Color palette
--- @return string JSON theme string
function M.generate(colors)
	colors = deepcopy(colors)

	local defs = generate_defs(colors)
	colors.opencode_defs = format_defs_json(defs, 4)

	local opencode = template(
		[[{
  "$schema": "https://opencode.ai/theme.json",
  "defs": {
${opencode_defs}
  },
  "theme": {
    "primary": {
      "dark": "blue",
      "light": "blue"
    },
    "secondary": {
      "dark": "mauve",
      "light": "mauve"
    },
    "accent": {
      "dark": "orange",
      "light": "orange"
    },
    "error": {
      "dark": "red",
      "light": "red"
    },
    "warning": {
      "dark": "yellow",
      "light": "yellow"
    },
    "success": {
      "dark": "green",
      "light": "green"
    },
    "info": {
      "dark": "blue",
      "light": "blue"
    },
    "text": {
      "dark": "text",
      "light": "text"
    },
    "textMuted": {
      "dark": "subtext0",
      "light": "subtext0"
    },
    "background": {
      "dark": "base",
      "light": "base"
    },
    "backgroundPanel": {
      "dark": "mantle",
      "light": "mantle"
    },
    "backgroundElement": {
      "dark": "surface0",
      "light": "surface0"
    },
    "border": {
      "dark": "overlay1",
      "light": "overlay1"
    },
    "borderActive": {
      "dark": "blue",
      "light": "blue"
    },
    "borderSubtle": {
      "dark": "surface1",
      "light": "surface1"
    },
    "diffAdded": {
      "dark": "green",
      "light": "green"
    },
    "diffRemoved": {
      "dark": "red",
      "light": "red"
    },
    "diffContext": {
      "dark": "subtext0",
      "light": "subtext0"
    },
    "diffHunkHeader": {
      "dark": "overlay2",
      "light": "overlay2"
    },
    "diffHighlightAdded": {
      "dark": "green",
      "light": "green"
    },
    "diffHighlightRemoved": {
      "dark": "red",
      "light": "red"
    },
    "diffAddedBg": {
      "dark": "surface0",
      "light": "surface0"
    },
    "diffRemovedBg": {
      "dark": "surface0",
      "light": "surface0"
    },
    "diffContextBg": {
      "dark": "base",
      "light": "base"
    },
    "diffLineNumber": {
      "dark": "overlay0",
      "light": "overlay0"
    },
    "diffAddedLineNumberBg": {
      "dark": "surface0",
      "light": "surface0"
    },
    "diffRemovedLineNumberBg": {
      "dark": "surface0",
      "light": "surface0"
    },
    "markdownText": {
      "dark": "text",
      "light": "text"
    },
    "markdownHeading": {
      "dark": "blue",
      "light": "blue"
    },
    "markdownLink": {
      "dark": "blue",
      "light": "blue"
    },
    "markdownLinkText": {
      "dark": "teal",
      "light": "teal"
    },
    "markdownCode": {
      "dark": "green",
      "light": "green"
    },
    "markdownBlockQuote": {
      "dark": "overlay2",
      "light": "overlay2"
    },
    "markdownEmph": {
      "dark": "text",
      "light": "text"
    },
    "markdownStrong": {
      "dark": "text",
      "light": "text"
    },
    "markdownHorizontalRule": {
      "dark": "overlay1",
      "light": "overlay1"
    },
    "markdownListItem": {
      "dark": "blue",
      "light": "blue"
    },
    "markdownListEnumeration": {
      "dark": "orange",
      "light": "orange"
    },
    "markdownImage": {
      "dark": "blue",
      "light": "blue"
    },
    "markdownImageText": {
      "dark": "teal",
      "light": "teal"
    },
    "markdownCodeBlock": {
      "dark": "text",
      "light": "text"
    },
    "syntaxComment": {
      "dark": "overlay2",
      "light": "overlay2"
    },
    "syntaxKeyword": {
      "dark": "mauve",
      "light": "mauve"
    },
    "syntaxFunction": {
      "dark": "blue",
      "light": "blue"
    },
    "syntaxVariable": {
      "dark": "text",
      "light": "text"
    },
    "syntaxString": {
      "dark": "green",
      "light": "green"
    },
    "syntaxNumber": {
      "dark": "orange",
      "light": "orange"
    },
    "syntaxType": {
      "dark": "teal",
      "light": "teal"
    },
    "syntaxOperator": {
      "dark": "blue",
      "light": "blue"
    },
    "syntaxPunctuation": {
      "dark": "subtext0",
      "light": "subtext0"
    }
  }
}]],
		colors
	)

	return opencode
end

return M
