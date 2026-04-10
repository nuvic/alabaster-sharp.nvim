-- Alabaster Sharp — terminal (ANSI) colors
-- Optimized for light-background terminal usage within Neovim.
-- Note: bright variants (#8–15) are kept distinct but darker than typical
-- dark-theme terminals so they remain legible on the warm off-white background.
local M = {}

function M.set(p)
  vim.g.terminal_color_0  = p.fg       -- black  → normal foreground
  vim.g.terminal_color_1  = p.error    -- red
  vim.g.terminal_color_2  = p.string   -- green
  vim.g.terminal_color_3  = p.comment  -- yellow → amber
  vim.g.terminal_color_4  = p.definition -- blue
  vim.g.terminal_color_5  = p.constant   -- magenta → violet
  vim.g.terminal_color_6  = "#005570"    -- cyan (dark teal, AAA on bg)
  vim.g.terminal_color_7  = p.bg         -- white → bg color

  vim.g.terminal_color_8  = "#5A5550"    -- bright black (medium gray)
  vim.g.terminal_color_9  = "#8B0010"    -- bright red
  vim.g.terminal_color_10 = "#1A5200"    -- bright green
  vim.g.terminal_color_11 = "#7A5200"    -- bright yellow (darker amber)
  vim.g.terminal_color_12 = "#1850C8"    -- bright blue (slightly lighter)
  vim.g.terminal_color_13 = "#6B2AB0"    -- bright magenta (lighter violet)
  vim.g.terminal_color_14 = "#006880"    -- bright cyan
  vim.g.terminal_color_15 = "#F8F8F6"    -- bright white
end

return M
