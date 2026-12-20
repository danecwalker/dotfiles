-- Colorscheme. Loaded before other plugins so highlight overrides stick.
-- Unifies all floats, blink.cmp popups, and pickers with pear/fff:
-- #080808 bg, #2e2e2e borders, #141414 selection, #80a0ff match accent.
local function apply_popup_theme()
  local set = vim.api.nvim_set_hl
  -- Core floats & popup menus
  set(0, "NormalFloat", { fg = "#c6c6c6", bg = "#080808" })
  set(0, "FloatBorder", { fg = "#2e2e2e", bg = "#080808" })
  set(0, "FloatTitle", { fg = "#e4e4e4", bg = "#080808", bold = true })
  set(0, "FloatFooter", { fg = "#525252", bg = "#080808" })
  set(0, "Pmenu", { fg = "#c6c6c6", bg = "#080808" })
  set(0, "PmenuSel", { fg = "#eeeeee", bg = "#141414", bold = true })
  set(0, "PmenuSbar", { bg = "#080808" })
  set(0, "PmenuThumb", { bg = "#2e2e2e" })

  -- blink.cmp completion menu, docs, and signature help
  set(0, "BlinkCmpMenu", { fg = "#c6c6c6", bg = "#080808" })
  set(0, "BlinkCmpMenuBorder", { fg = "#2e2e2e", bg = "#080808" })
  set(0, "BlinkCmpMenuSelection", { fg = "#eeeeee", bg = "#141414", bold = true })
  set(0, "BlinkCmpDoc", { fg = "#c6c6c6", bg = "#080808" })
  set(0, "BlinkCmpDocBorder", { fg = "#2e2e2e", bg = "#080808" })
  set(0, "BlinkCmpDocSeparator", { fg = "#2e2e2e", bg = "#080808" })
  set(0, "BlinkCmpSignatureHelp", { fg = "#c6c6c6", bg = "#080808" })
  set(0, "BlinkCmpSignatureHelpBorder", { fg = "#2e2e2e", bg = "#080808" })
  set(0, "BlinkCmpLabel", { fg = "#c6c6c6" })
  set(0, "BlinkCmpLabelMatch", { fg = "#80a0ff", bold = true })
  set(0, "BlinkCmpLabelDetail", { fg = "#6c6c6c" })
  set(0, "BlinkCmpLabelDescription", { fg = "#6c6c6c" })
  set(0, "BlinkCmpGhostText", { fg = "#4e4e4e" })
end

vim.cmd("colorscheme moonfly")
apply_popup_theme()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("devdane.popup_theme", { clear = true }),
  pattern = "moonfly",
  callback = apply_popup_theme,
})
