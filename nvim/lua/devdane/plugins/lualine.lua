-- Statusline. Matches moonfly colors; no separators for a flat look.
require("lualine").setup({
  options = {
    theme = "moonfly",
    component_separators = "",
    section_separators = { left = "", right = "" },
    globalstatus = true, -- one statusline across all splits
  },
  sections = {
    lualine_c = { { "filename", path = 1 } }, -- show relative path, not just basename
    lualine_x = { "diagnostics", "filetype" },
  },
})
