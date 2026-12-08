-- Statusline. Matches moonfly colors; no separators for a flat look.
local function subtl_fg()
  local hl = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  return hl and hl.fg and { fg = string.format("#%06x", hl.fg) } or nil
end

require("lualine").setup({
  options = {
    theme = "moonfly",
    component_separators = "",
    section_separators = { left = "", right = "" },
    globalstatus = true, -- one statusline across all splits
  },
  sections = {
    lualine_c = { { "filename", path = 1 } }, -- show relative path, not just basename
    lualine_x = {
      {
        function()
          local ok, pear = pcall(require, "pear")
          if not ok then return "" end
          local p = pear.status_parts()
          return p.effort and string.format("🍐 %s (%s)", p.model, p.effort) or ("🍐 " .. p.model)
        end,
        padding = { left = 1, right = 0 },
      },
      {
        function()
          local ok, pear = pcall(require, "pear")
          return ok and (pear.status_parts().state or "") or ""
        end,
        color = subtl_fg,
        padding = { left = 1, right = 1 },
      },
      "diagnostics", "filetype"
    },
  },
})
