local M = {}

-- Load and activate the colorscheme.
-- opts.variant: "light" (default) | "light-bg"
function M.load(opts)
  opts = opts or {}
  local variant   = opts.variant or "light"
  local is_bg     = variant == "light-bg"

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.background       = "light"
  vim.g.colors_name      = is_bg and "alabaster-sharp-bg" or "alabaster-sharp"

  local palette    = require("alabaster-sharp.palette")
  local highlights = require("alabaster-sharp.highlights")
  local terminal   = require("alabaster-sharp.terminal")

  local p   = palette.light
  local hls = highlights.get(p, is_bg)

  for group, spec in pairs(hls) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  terminal.set(p)
end

return M
