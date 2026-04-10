-- Alabaster Sharp — highlight definitions
--
-- Core philosophy (from tonsky/alabaster):
--   Only four things get color:
--     1. Strings           → green
--     2. Constants         → purple  (numbers, booleans, symbols)
--     3. Comments          → amber   (or bg-highlight in the -bg variant)
--     4. Top-level defs    → blue    (functions, types, modules)
--   Everything else (keywords, operators, punctuation, variables) → plain fg.

local M = {}

function M.get(p, bg_variant)
  -- Comment style switches between text-color and background-highlight variants
  local comment_hl                  = bg_variant
      and { fg = p.fg, bg = p.comment_bg }
      or { fg = p.comment }

  local h                           = {}

  -- ── Base ──────────────────────────────────────────────────────────────
  h.Normal                          = { fg = p.fg, bg = p.bg }
  h.NormalFloat                     = { fg = p.fg, bg = p.float_bg }
  h.NormalNC                        = { fg = p.fg, bg = p.bg }
  h.EndOfBuffer                     = { fg = p.bg }
  h.NonText                         = { fg = p.border }
  h.Whitespace                      = { fg = p.border }
  h.SpecialKey                      = { fg = p.border }
  h.Conceal                         = { fg = p.line_nr }

  -- ── Syntax — the four categories ──────────────────────────────────────
  h.Comment                         = comment_hl
  h.String                          = { fg = p.string }
  h.Character                       = { fg = p.string }
  h.Number                          = { fg = p.constant }
  h.Float                           = { fg = p.constant }
  h.Boolean                         = { fg = p.constant }
  h.Constant                        = { fg = p.constant }
  h.Function                        = { fg = p.definition }
  h.Type                            = { fg = p.definition }
  h.Structure                       = { link = "Type" }
  h.StorageClass                    = { link = "Type" }
  h.Typedef                         = { link = "Type" }
  h.Todo                            = comment_hl

  -- Syntax — everything else intentionally plain
  h.Identifier                      = { fg = p.fg }
  h.Statement                       = { fg = p.fg }
  h.Conditional                     = { fg = p.fg }
  h.Repeat                          = { fg = p.fg }
  h.Label                           = { fg = p.fg }
  h.Operator                        = { fg = p.fg }
  h.Keyword                         = { fg = p.fg }
  h.Exception                       = { fg = p.fg }
  h.PreProc                         = { fg = p.fg }
  h.Include                         = { fg = p.fg }
  h.Define                          = { fg = p.fg }
  h.Macro                           = { fg = p.fg }
  h.PreCondit                       = { fg = p.fg }
  h.Special                         = { fg = p.fg }
  h.SpecialChar                     = { fg = p.fg }
  h.Tag                             = { fg = p.fg }
  h.Delimiter                       = { fg = p.fg }
  h.Debug                           = { fg = p.fg }
  h.SpecialComment                  = { link = "Comment" }
  h.Underlined                      = { fg = p.fg, underline = true }
  h.Ignore                          = { fg = p.fg }
  h.Error                           = { fg = p.error }

  -- ── UI chrome ─────────────────────────────────────────────────────────
  h.ColorColumn                     = { bg = p.cursor_line }
  h.CursorColumn                    = { bg = p.cursor_line }
  h.CursorLine                      = { bg = p.cursor_line }
  h.CursorLineNr                    = { fg = p.fg }
  h.LineNr                          = { fg = p.line_nr }
  h.LineNrAbove                     = { fg = p.line_nr }
  h.LineNrBelow                     = { fg = p.line_nr }
  h.SignColumn                      = { bg = p.bg }
  h.FoldColumn                      = { fg = p.line_nr, bg = p.bg }
  h.Folded                          = { fg = p.comment, bg = p.cursor_line }

  h.Directory                       = { fg = p.definition }
  h.Title                           = { fg = p.definition }

  h.VertSplit                       = { fg = p.win_sep }
  h.WinSeparator                    = { fg = p.win_sep }

  h.StatusLine                      = { fg = p.fg, bg = p.sl_bg }
  h.StatusLineNC                    = { fg = p.line_nr, bg = p.sl_nc_bg }

  h.TabLine                         = { fg = p.line_nr, bg = p.sl_bg }
  h.TabLineFill                     = { fg = p.line_nr, bg = p.sl_bg }
  h.TabLineSel                      = { fg = p.fg, bg = p.bg }

  h.WinBar                          = { fg = p.fg, bg = p.bg }
  h.WinBarNC                        = { fg = p.line_nr, bg = p.bg }

  -- ── Floating windows ──────────────────────────────────────────────────
  h.FloatBorder                     = { fg = p.border, bg = p.float_bg }
  h.FloatTitle                      = { fg = p.definition, bg = p.float_bg }

  -- ── Selection / search ────────────────────────────────────────────────
  h.Visual                          = { bg = p.visual }
  h.VisualNOS                       = { bg = p.visual }
  h.Search                          = { fg = p.fg, bg = p.search }
  h.IncSearch                       = { fg = p.fg, bg = p.inc_search }
  h.Substitute                      = { fg = p.fg, bg = p.search }
  h.MatchParen                      = { fg = p.fg, bg = p.inc_search }
  h.QuickFixLine                    = { bg = p.visual }

  -- ── Messages ──────────────────────────────────────────────────────────
  h.ErrorMsg                        = { fg = p.error }
  h.WarningMsg                      = { fg = p.warning }
  h.ModeMsg                         = { fg = p.fg }
  h.MsgArea                         = { fg = p.fg }
  h.MsgSeparator                    = { fg = p.win_sep }
  h.MoreMsg                         = { fg = p.definition }
  h.Question                        = { fg = p.definition }

  -- ── Completion menu ───────────────────────────────────────────────────
  h.Pmenu                           = { fg = p.fg, bg = p.pmenu_bg }
  h.PmenuSel                        = { fg = p.fg, bg = p.pmenu_sel }
  h.PmenuSbar                       = { bg = p.pmenu_sbar }
  h.PmenuThumb                      = { bg = p.pmenu_thumb }
  h.PmenuKind                       = { fg = p.definition, bg = p.pmenu_bg }
  h.PmenuKindSel                    = { fg = p.definition, bg = p.pmenu_sel }
  h.PmenuExtra                      = { fg = p.line_nr, bg = p.pmenu_bg }
  h.PmenuExtraSel                   = { fg = p.line_nr, bg = p.pmenu_sel }

  h.WildMenu                        = { fg = p.fg, bg = p.visual }

  -- ── Spell ─────────────────────────────────────────────────────────────
  h.SpellBad                        = { undercurl = true, sp = p.error }
  h.SpellCap                        = { undercurl = true, sp = p.warning }
  h.SpellLocal                      = { undercurl = true, sp = p.info }
  h.SpellRare                       = { undercurl = true, sp = p.hint }

  -- ── Diff ──────────────────────────────────────────────────────────────
  h.DiffAdd                         = { bg = p.diff_add }
  h.DiffChange                      = { bg = p.diff_change }
  h.DiffDelete                      = { fg = p.diff_delete_fg, bg = p.diff_delete }
  h.DiffText                        = { bg = p.diff_change, underline = true }

  -- nvim 0.10+ named diff groups
  h.Added                           = { fg = p.diff_add_fg }
  h.Changed                         = { fg = p.diff_change_fg }
  h.Removed                         = { fg = p.diff_delete_fg }

  -- ── Diagnostics ───────────────────────────────────────────────────────
  h.DiagnosticError                 = { fg = p.error }
  h.DiagnosticWarn                  = { fg = p.warning }
  h.DiagnosticInfo                  = { fg = p.info }
  h.DiagnosticHint                  = { fg = p.hint }
  h.DiagnosticOk                    = { fg = p.string }

  h.DiagnosticVirtualTextError      = { fg = p.error }
  h.DiagnosticVirtualTextWarn       = { fg = p.warning }
  h.DiagnosticVirtualTextInfo       = { fg = p.info }
  h.DiagnosticVirtualTextHint       = { fg = p.hint }

  h.DiagnosticUnderlineError        = { undercurl = true, sp = p.error }
  h.DiagnosticUnderlineWarn         = { undercurl = true, sp = p.warning }
  h.DiagnosticUnderlineInfo         = { undercurl = true, sp = p.info }
  h.DiagnosticUnderlineHint         = { undercurl = true, sp = p.hint }

  h.DiagnosticFloatingError         = { fg = p.error }
  h.DiagnosticFloatingWarn          = { fg = p.warning }
  h.DiagnosticFloatingInfo          = { fg = p.info }
  h.DiagnosticFloatingHint          = { fg = p.hint }

  h.DiagnosticSignError             = { fg = p.error }
  h.DiagnosticSignWarn              = { fg = p.warning }
  h.DiagnosticSignInfo              = { fg = p.info }
  h.DiagnosticSignHint              = { fg = p.hint }

  h.DiagnosticDeprecated            = { strikethrough = true, sp = p.warning }

  -- ── LSP ───────────────────────────────────────────────────────────────
  h.LspReferenceText                = { bg = p.cursor_line }
  h.LspReferenceRead                = { bg = p.cursor_line }
  h.LspReferenceWrite               = { bg = p.visual }
  h.LspInlayHint                    = { fg = p.line_nr, bg = p.sl_nc_bg }
  h.LspCodeLens                     = { fg = p.line_nr }
  h.LspSignatureActiveParameter     = { bg = p.search }

  -- ── Treesitter — comments ─────────────────────────────────────────────
  h["@comment"]                     = { link = "Comment" }
  h["@comment.documentation"]       = { link = "Comment" }
  h["@comment.error"]               = comment_hl
  h["@comment.warning"]             = comment_hl
  h["@comment.todo"]                = comment_hl
  h["@comment.note"]                = comment_hl

  -- Treesitter — strings
  h["@string"]                      = { link = "String" }
  h["@string.escape"]               = { link = "String" }
  h["@string.special"]              = { link = "String" }
  h["@string.special.url"]          = { fg = p.string, underline = true }
  h["@string.special.symbol"]       = { link = "String" }
  h["@string.regexp"]               = { link = "String" }
  h["@character"]                   = { link = "Character" }
  h["@character.special"]           = { link = "Character" }

  -- Treesitter — constants / numbers / booleans
  h["@constant"]                    = { link = "Constant" }
  h["@constant.builtin"]            = { link = "Constant" }
  h["@constant.macro"]              = { link = "Constant" }
  h["@number"]                      = { link = "Number" }
  h["@number.float"]                = { link = "Float" }
  h["@boolean"]                     = { link = "Boolean" }

  -- Treesitter — definitions (blue)
  -- @function = definition context; @function.call = call site (no color)
  h["@function"]                    = { link = "Function" }
  h["@function.builtin"]            = { link = "Function" }
  h["@function.call"]               = { fg = p.fg }
  h["@function.method"]             = { link = "Function" }
  h["@function.method.call"]        = { fg = p.fg }
  h["@constructor"]                 = { link = "Function" }
  h["@type"]                        = { link = "Type" }
  h["@type.builtin"]                = { fg = p.fg }
  h["@type.definition"]             = { link = "Type" }
  h["@type.qualifier"]              = { fg = p.fg }
  h["@module"]                      = { link = "Type" }
  h["@module.builtin"]              = { link = "Type" }
  h["@namespace"]                   = { link = "Type" }
  h["@attribute"]                   = { link = "Type" }
  h["@attribute.builtin"]           = { link = "Type" }

  -- Treesitter — variables: no color
  h["@variable"]                    = { fg = p.fg }
  h["@variable.builtin"]            = { fg = p.fg }
  h["@variable.parameter"]          = { fg = p.fg }
  h["@variable.parameter.builtin"]  = { fg = p.fg }
  h["@variable.member"]             = { fg = p.fg }

  -- Treesitter — keywords: no color (the whole point)
  h["@keyword"]                     = { fg = p.fg }
  h["@keyword.function"]            = { fg = p.fg }
  h["@keyword.operator"]            = { fg = p.fg }
  h["@keyword.import"]              = { fg = p.fg }
  h["@keyword.type"]                = { fg = p.fg }
  h["@keyword.modifier"]            = { fg = p.fg }
  h["@keyword.repeat"]              = { fg = p.fg }
  h["@keyword.return"]              = { fg = p.fg }
  h["@keyword.exception"]           = { fg = p.fg }
  h["@keyword.conditional"]         = { fg = p.fg }
  h["@keyword.conditional.ternary"] = { fg = p.fg }
  h["@keyword.coroutine"]           = { fg = p.fg }
  h["@keyword.debug"]               = { fg = p.fg }
  h["@keyword.directive"]           = { fg = p.fg }
  h["@keyword.directive.define"]    = { fg = p.fg }

  -- Treesitter — operators / punctuation: no color
  h["@operator"]                    = { fg = p.fg }
  h["@punctuation.bracket"]         = { fg = p.fg }
  h["@punctuation.delimiter"]       = { fg = p.fg }
  h["@punctuation.special"]         = { fg = p.fg }
  h["@label"]                       = { fg = p.fg }

  -- Treesitter — tags (HTML/JSX): tag names are like definitions
  h["@tag"]                         = { link = "Function" }
  h["@tag.builtin"]                 = { link = "Function" }
  h["@tag.attribute"]               = { fg = p.fg }
  h["@tag.delimiter"]               = { fg = p.fg }

  -- Treesitter — markup (Markdown, etc.)
  h["@markup.strong"]               = { bold = true }
  h["@markup.italic"]               = { italic = true }
  h["@markup.strikethrough"]        = { strikethrough = true }
  h["@markup.underline"]            = { underline = true }
  h["@markup.heading"]              = { fg = p.definition }
  h["@markup.heading.1"]            = { fg = p.definition }
  h["@markup.heading.2"]            = { fg = p.definition }
  h["@markup.heading.3"]            = { fg = p.definition }
  h["@markup.heading.4"]            = { fg = p.definition }
  h["@markup.heading.5"]            = { fg = p.definition }
  h["@markup.heading.6"]            = { fg = p.definition }
  h["@markup.quote"]                = { link = "Comment" }
  h["@markup.math"]                 = { link = "String" }
  h["@markup.link"]                 = { fg = p.definition, underline = true }
  h["@markup.link.label"]           = { link = "String" }
  h["@markup.link.url"]             = { fg = p.string, underline = true }
  h["@markup.raw"]                  = { link = "String" }
  h["@markup.raw.block"]            = { link = "String" }
  h["@markup.list"]                 = { fg = p.fg }
  h["@markup.list.checked"]         = { fg = p.string }
  h["@markup.list.unchecked"]       = { fg = p.line_nr }

  -- Treesitter — diff
  h["@diff.plus"]                   = { fg = p.diff_add_fg, bg = p.diff_add }
  h["@diff.minus"]                  = { fg = p.diff_delete_fg, bg = p.diff_delete }
  h["@diff.delta"]                  = { fg = p.diff_change_fg, bg = p.diff_change }

  -- Treesitter — misc
  h["@none"]                        = { fg = p.fg }
  h["@conceal"]                     = { fg = p.line_nr }

  -- ── LSP semantic tokens ───────────────────────────────────────────────
  -- All usage sites: plain. Declaration sites get blue via typemod below.
  h["@lsp.type.class"]              = { fg = p.fg }
  h["@lsp.type.interface"]          = { fg = p.fg }
  h["@lsp.type.struct"]             = { fg = p.fg }
  h["@lsp.type.enum"]               = { fg = p.fg }
  h["@lsp.type.enumMember"]         = { link = "Constant" }
  h["@lsp.type.type"]               = { fg = p.fg }
  h["@lsp.type.typeParameter"]      = { fg = p.fg }
  h["@lsp.type.namespace"]          = { fg = p.fg }
  h["@lsp.type.decorator"]          = { fg = p.fg }

  -- Functions: calls plain, declarations blue via typemod below
  h["@lsp.type.function"]           = { fg = p.fg }
  h["@lsp.type.method"]             = { fg = p.fg }
  h["@lsp.type.macro"]              = { fg = p.fg }

  -- Declaration / definition sites → blue (more specific, overrides type rules above)
  h["@lsp.mod.declaration"]                    = { fg = p.fg }  -- reset catch-all
  h["@lsp.typemod.class.declaration"]          = { fg = p.definition }
  h["@lsp.typemod.class.definition"]           = { fg = p.definition }
  h["@lsp.typemod.interface.declaration"]      = { fg = p.definition }
  h["@lsp.typemod.struct.declaration"]         = { fg = p.definition }
  h["@lsp.typemod.enum.declaration"]           = { fg = p.definition }
  h["@lsp.typemod.function.declaration"]       = { fg = p.definition }
  h["@lsp.typemod.function.definition"]        = { fg = p.definition }
  h["@lsp.typemod.method.declaration"]         = { fg = p.definition }
  h["@lsp.typemod.macro.declaration"]          = { fg = p.definition }
  h["@lsp.typemod.type.declaration"]           = { fg = p.definition }
  h["@lsp.typemod.namespace.declaration"]      = { fg = p.definition }
  h["@lsp.typemod.enumMember.defaultLibrary"]  = { fg = p.fg }

  -- Variables / parameters → no color
  h["@lsp.type.variable"]           = { fg = p.fg }
  h["@lsp.type.parameter"]          = { fg = p.fg }
  h["@lsp.type.property"]           = { fg = p.fg }
  h["@lsp.type.event"]              = { fg = p.fg }

  -- Keywords → no color
  h["@lsp.type.keyword"]            = { fg = p.fg }
  h["@lsp.type.modifier"]           = { fg = p.fg }
  h["@lsp.type.operator"]           = { fg = p.fg }

  -- Literals
  h["@lsp.type.number"]             = { link = "Number" }
  h["@lsp.type.string"]             = { link = "String" }
  h["@lsp.type.regexp"]             = { link = "String" }
  h["@lsp.type.comment"]            = { link = "Comment" }

  -- ── Gitsigns ──────────────────────────────────────────────────────────
  h.GitSignsAdd                     = { fg = p.diff_add_fg }
  h.GitSignsChange                  = { fg = p.diff_change_fg }
  h.GitSignsDelete                  = { fg = p.diff_delete_fg }

  h.GitSignsAddNr                   = { fg = p.diff_add_fg }
  h.GitSignsChangeNr                = { fg = p.diff_change_fg }
  h.GitSignsDeleteNr                = { fg = p.diff_delete_fg }

  h.GitSignsAddLn                   = { bg = p.diff_add }
  h.GitSignsChangeLn                = { bg = p.diff_change }
  h.GitSignsDeleteLn                = { bg = p.diff_delete }

  h.GitSignsAddPreview              = { bg = p.diff_add }
  h.GitSignsDeletePreview           = { bg = p.diff_delete }

  h.GitSignsCurrentLineBlame        = { fg = p.line_nr }

  -- ── Neogit ────────────────────────────────────────────────────────────
  -- Status buffer base
  h.NeogitNormal                    = { fg = p.fg, bg = p.bg }
  h.NeogitFloat                     = { fg = p.fg, bg = p.float_bg }
  h.NeogitFloatBorder               = { fg = p.border, bg = p.float_bg }
  h.NeogitFold                      = { fg = p.fg }
  h.NeogitFoldColumn                = { fg = p.line_nr, bg = p.bg }
  h.NeogitSignColumn                = { bg = p.bg }

  -- Branches / refs
  h.NeogitBranch                    = { fg = p.definition, bold = true }
  h.NeogitBranchHead                = { fg = p.definition, bold = true, underline = true }
  h.NeogitRemote                    = { fg = p.constant, bold = true }
  h.NeogitObjectId                  = { fg = p.line_nr }
  h.NeogitStash                     = { fg = p.comment }
  h.NeogitTagName                   = { fg = p.constant }
  h.NeogitTagDistance               = { fg = p.line_nr }
  h.NeogitStatusHEAD                = { fg = p.fg, bold = true }

  -- Section headers
  h.NeogitSectionHeader             = { fg = p.fg, bold = true }
  h.NeogitSectionHeaderCount        = { fg = p.line_nr }

  -- Change labels
  h.NeogitChangeModified            = { fg = p.comment }
  h.NeogitChangeAdded               = { fg = p.string }
  h.NeogitChangeDeleted             = { fg = p.error }
  h.NeogitChangeRenamed             = { fg = p.definition }
  h.NeogitChangeUpdated             = { fg = p.definition }
  h.NeogitChangeCopied              = { fg = p.constant }
  h.NeogitChangeNewFile             = { fg = p.string }
  h.NeogitChangeUnmerged            = { fg = p.error }

  -- Diff
  h.NeogitDiffHeader                = { fg = p.fg, bg = p.sl_bg, bold = true }
  h.NeogitDiffContext               = { fg = p.fg, bg = p.bg }
  h.NeogitDiffAdd                   = { fg = p.diff_add_fg, bg = p.diff_add }
  h.NeogitDiffDelete                = { fg = p.diff_delete_fg, bg = p.diff_delete }
  h.NeogitHunkHeader                = { fg = p.comment, bg = p.sl_bg }

  -- Diff — cursor context (accented)
  h.NeogitDiffHeaderHighlight       = { fg = p.fg, bg = p.border, bold = true }
  h.NeogitDiffContextHighlight      = { fg = p.fg, bg = p.cursor_line }
  h.NeogitDiffAddHighlight          = { fg = p.diff_add_fg, bg = p.diff_add }
  h.NeogitDiffDeleteHighlight       = { fg = p.diff_delete_fg, bg = p.diff_delete }
  h.NeogitHunkHeaderHighlight       = { fg = p.comment, bg = p.border }

  -- Diff — cursor line
  h.NeogitDiffHeaderCursor          = { fg = p.fg, bg = p.border, bold = true }
  h.NeogitDiffContextCursor         = { fg = p.fg, bg = p.cursor_line }
  h.NeogitDiffAddCursor             = { fg = p.diff_add_fg, bg = p.diff_add }
  h.NeogitDiffDeleteCursor          = { fg = p.diff_delete_fg, bg = p.diff_delete }
  h.NeogitHunkHeaderCursor          = { fg = p.comment, bg = p.border }

  -- Inline diff (word-level)
  h.NeogitDiffAddInline             = { fg = p.diff_add_fg, bg = p.diff_add, bold = true }
  h.NeogitDiffDeleteInline          = { fg = p.diff_delete_fg, bg = p.diff_delete, bold = true }

  -- Active item
  h.NeogitActiveItem                = { bg = p.cursor_line }

  -- File path / commit view
  h.NeogitFilePath                  = { fg = p.definition }
  h.NeogitCommitViewHeader          = { fg = p.fg, bold = true }

  -- Graph
  h.NeogitGraphAuthor               = { fg = p.definition }
  h.NeogitGraphGray                 = { fg = p.line_nr }
  h.NeogitGraphBoldGray             = { fg = p.line_nr, bold = true }
  h.NeogitGraphRed                  = { fg = p.error }
  h.NeogitGraphBoldRed              = { fg = p.error, bold = true }
  h.NeogitGraphGreen                = { fg = p.string }
  h.NeogitGraphBoldGreen            = { fg = p.string, bold = true }
  h.NeogitGraphYellow               = { fg = p.comment }
  h.NeogitGraphBoldYellow           = { fg = p.comment, bold = true }
  h.NeogitGraphBlue                 = { fg = p.definition }
  h.NeogitGraphBoldBlue             = { fg = p.definition, bold = true }
  h.NeogitGraphPurple               = { fg = p.constant }
  h.NeogitGraphBoldPurple           = { fg = p.constant, bold = true }
  h.NeogitGraphCyan                 = { fg = p.string }
  h.NeogitGraphBoldCyan             = { fg = p.string, bold = true }
  h.NeogitGraphWhite                = { fg = p.fg }
  h.NeogitGraphBoldWhite            = { fg = p.fg, bold = true }
  h.NeogitGraphBlack                = { fg = p.line_nr }
  h.NeogitGraphBoldBlack            = { fg = p.line_nr, bold = true }
  h.NeogitGraphOrange               = { fg = p.warning }

  -- Popups
  h.NeogitPopupSectionTitle         = { fg = p.fg, bold = true }
  h.NeogitPopupBranchName           = { fg = p.definition, bold = true }
  h.NeogitPopupBold                 = { bold = true }
  h.NeogitPopupSwitchKey            = { fg = p.definition }
  h.NeogitPopupSwitchEnabled        = { fg = p.string }
  h.NeogitPopupSwitchDisabled       = { fg = p.line_nr }
  h.NeogitPopupOptionKey            = { fg = p.definition }
  h.NeogitPopupOptionEnabled        = { fg = p.string }
  h.NeogitPopupOptionDisabled       = { fg = p.line_nr }
  h.NeogitPopupConfigKey            = { fg = p.definition }
  h.NeogitPopupConfigEnabled        = { fg = p.string }
  h.NeogitPopupConfigDisabled       = { fg = p.line_nr }
  h.NeogitPopupActionKey            = { fg = p.definition }
  h.NeogitPopupActionDisabled       = { fg = p.line_nr }

  -- Command history
  h.NeogitCommandText               = { fg = p.fg }
  h.NeogitCommandTime               = { fg = p.line_nr }
  h.NeogitCommandCodeNormal         = { fg = p.string }
  h.NeogitCommandCodeError          = { fg = p.error }

  -- Commit select buffer
  h.NeogitFloatHeader               = { fg = p.fg, bg = p.sl_bg, bold = true }
  h.NeogitFloatHeaderHighlight      = { fg = p.definition, bg = p.sl_bg, bold = true }

  -- ── fzf-lua ───────────────────────────────────────────────────────────
  h.FzfLuaNormal                    = { fg = p.fg, bg = p.float_bg }
  h.FzfLuaBorder                    = { fg = p.border, bg = p.float_bg }
  h.FzfLuaTitle                     = { fg = p.definition, bg = p.float_bg }
  h.FzfLuaPreviewNormal             = { fg = p.fg, bg = p.bg }
  h.FzfLuaPreviewBorder             = { fg = p.border, bg = p.bg }
  h.FzfLuaPreviewTitle              = { fg = p.definition, bg = p.bg }
  h.FzfLuaCursorLine                = { bg = p.cursor_line }
  h.FzfLuaCursorLineNr              = { fg = p.fg, bg = p.cursor_line }
  h.FzfLuaSearch                    = { fg = p.fg, bg = p.search }

  h.FzfLuaScrollBorderEmpty         = { fg = p.border }
  h.FzfLuaScrollBorderFull          = { fg = p.border }
  h.FzfLuaScrollFloatEmpty          = { bg = p.pmenu_sbar }
  h.FzfLuaScrollFloatFull           = { bg = p.pmenu_thumb }

  h.FzfLuaHeaderText                = { fg = p.definition }
  h.FzfLuaHeaderBind                = { fg = p.comment }

  h.FzfLuaBufNr                     = { fg = p.line_nr }
  h.FzfLuaBufName                   = { fg = p.definition }
  h.FzfLuaBufFlag1                  = { fg = p.string }
  h.FzfLuaBufFlag2                  = { fg = p.constant }
  h.FzfLuaBufLineNr                 = { fg = p.line_nr }

  h.FzfLuaTabTitle                  = { fg = p.definition }
  h.FzfLuaTabMarker                 = { fg = p.string }

  h.FzfLuaPathColNr                 = { fg = p.line_nr }
  h.FzfLuaPathLineNr                = { fg = p.line_nr }
  h.FzfLuaLiveSym                   = { fg = p.constant }

  return h
end

return M
