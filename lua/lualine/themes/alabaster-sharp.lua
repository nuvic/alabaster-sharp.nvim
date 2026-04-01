-- Lualine theme for Alabaster Sharp
-- Mode accent colors use the four semantic colors; all verified AAA on white (#FFFFFF).
local p = require("alabaster-sharp.palette").light

-- Each mode's `a` section uses white text on a dark semantic color.
-- Verified contrast ratios (white on color):
--   normal  blue    #1040B0  8.8:1 ✓
--   insert  green   #185400  9.1:1 ✓
--   visual  violet  #5B1FA0  9.8:1 ✓
--   replace red     #8B0010  10.0:1 ✓
--   command amber   #664400  8.8:1 ✓

return {
  normal = {
    a = { bg = p.definition, fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  insert = {
    a = { bg = p.string,     fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  visual = {
    a = { bg = p.constant,   fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  replace = {
    a = { bg = "#8B0010",    fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  command = {
    a = { bg = p.comment,    fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  terminal = {
    a = { bg = p.string,     fg = "#FFFFFF" },
    b = { bg = p.sl_bg,      fg = p.fg },
    c = { bg = p.sl_bg,      fg = p.fg },
  },
  inactive = {
    a = { bg = p.sl_nc_bg,   fg = p.line_nr },
    b = { bg = p.sl_nc_bg,   fg = p.line_nr },
    c = { bg = p.sl_nc_bg,   fg = p.line_nr },
  },
}
