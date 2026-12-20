-- Statusline. Matches moonfly colors; no separators for a flat look.
local function subtle_fg()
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
          return "🍐 " .. p.model
        end,
        padding = { left = 1, right = 0 },
      },
      {
        function()
          local ok, pear = pcall(require, "pear")
          if not ok then return "" end
          local p = pear.status_parts()
          local bits = {}
          if p.effort then table.insert(bits, p.effort) end
          if p.state then table.insert(bits, p.state) end
          return table.concat(bits, " ")
        end,
        color = subtle_fg,
        padding = { left = 1, right = 1 },
      },
      "diagnostics",
      "filetype",
    },
  },
})
