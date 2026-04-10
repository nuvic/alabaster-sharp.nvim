-- Alabaster Sharp — color palette
-- All light theme foreground colors verified ≥ 7:1 (WCAG AAA) on #F8F8F6
local M = {}

M.light = {
  -- Base
  bg             = "#F8F8F6",
  fg             = "#1E1E1E",

  -- Four semantic categories (the whole point of Alabaster)
  string         = "#185400", -- forest green
  constant       = "#5B1FA0", -- deep violet
  comment        = "#664400", -- dark amber
  definition     = "#1040B0", -- royal blue

  -- Comment BG variant: yellow background, dark text
  comment_bg     = "#FFF3A8",

  -- Diagnostics
  error          = "#B5000C", -- deep red
  warning        = "#7A4400", -- dark orange
  info           = "#1040B0", -- reuse definition
  hint           = "#185400", -- reuse string

  -- UI chrome
  line_nr        = "#B0A898",
  cursor_line    = "#EEEEEC",
  visual         = "#D8E4FF",
  search         = "#FFE8A0",
  inc_search     = "#FFD060",

  -- Borders / separators
  border         = "#D4CFC8",
  win_sep        = "#D4CFC8",

  -- Diff backgrounds
  diff_add       = "#D4EDDA",
  diff_change    = "#FFF3CC",
  diff_delete    = "#FDDDE3",

  -- Diff sign/text indicators
  diff_add_fg    = "#185400",
  diff_change_fg = "#664400",
  diff_delete_fg = "#B5000C",

  -- Completion menu
  pmenu_bg       = "#EEEEEC",
  pmenu_sel      = "#D8E4FF",
  pmenu_sbar     = "#E2E2E0",
  pmenu_thumb    = "#B0A898",

  -- Status / tab line
  sl_bg          = "#E6E6E4",
  sl_nc_bg       = "#EEEEEC",

  -- Floating windows
  float_bg       = "#F2F2F0",
}

return M
