-- Alabaster Sharp — color palette
-- All light theme foreground colors verified ≥ 7:1 (WCAG AAA) on #FAF8F5
local M = {}

M.light = {
  -- Base
  bg         = "#FAF9F5",
  fg         = "#1E1E1E",  -- 14.4:1

  -- Four semantic categories (the whole point of Alabaster)
  string     = "#185400",  -- forest green  8.6:1
  constant   = "#5B1FA0",  -- deep violet   9.3:1
  comment    = "#664400",  -- dark amber    8.3:1
  definition = "#1040B0",  -- royal blue    8.3:1

  -- Comment BG variant: yellow background, dark text
  comment_bg = "#FFF3A8",

  -- Diagnostics
  error   = "#B5000C",  -- deep red     8.5:1
  warning = "#7A4400",  -- dark orange  8.4:1
  info    = "#1040B0",  -- reuse definition
  hint    = "#185400",  -- reuse string

  -- UI chrome
  line_nr    = "#B0A898",
  cursor_line = "#F0EDE8",
  visual     = "#D8E4FF",
  search     = "#FFE8A0",
  inc_search = "#FFD060",

  -- Borders / separators
  border  = "#D4CFC8",
  win_sep = "#D4CFC8",

  -- Diff backgrounds
  diff_add    = "#D4EDDA",
  diff_change = "#FFF3CC",
  diff_delete = "#FDDDE3",

  -- Diff sign/text indicators
  diff_add_fg    = "#185400",
  diff_change_fg = "#664400",
  diff_delete_fg = "#B5000C",

  -- Completion menu
  pmenu_bg    = "#F0EDE8",
  pmenu_sel   = "#D8E4FF",
  pmenu_sbar  = "#E8E4DE",
  pmenu_thumb = "#B0A898",

  -- Status / tab line
  sl_bg    = "#EAE7E2",
  sl_nc_bg = "#F0EDE8",

  -- Floating windows
  float_bg = "#F4F2EE",
}

return M
