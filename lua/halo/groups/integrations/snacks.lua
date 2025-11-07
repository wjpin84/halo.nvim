local M = {}

function M.get(colors, config)
  local theme = {}

  -- Input (Snacks.input uses winhighlight mapping to these groups)
  theme.SnacksInputNormal = { fg = colors.text, bg = colors.surface1 }
  theme.SnacksInputBorder = { fg = colors.overlay2, bg = colors.surface1 }
  theme.SnacksInputTitle  = { fg = colors.mauve or colors.blue, bg = colors.surface1, bold = not config.no_bold }

  -- Notifier / notifications
  theme.SnacksNotifierNormal = { fg = colors.text, bg = colors.mantle }
  theme.SnacksNotifierBorder = { fg = colors.overlay2, bg = colors.mantle }
  theme.SnacksNotifierTitle  = { fg = colors.blue, bg = colors.mantle, bold = not config.no_bold }
  theme.SnacksNotifierHistory = { fg = colors.text, bg = colors.surface0 }

  -- Dashboard
  theme.SnacksDashboardNormal = { fg = colors.text, bg = config.transparent_background and "NONE" or colors.base }

  -- Generic float style used by Snacks styles.float
  theme.SnacksFloat = { fg = colors.text, bg = colors.surface0 }
  theme.SnacksFloatBorder = { fg = colors.overlay2, bg = colors.surface0 }

  return theme
end

return M
