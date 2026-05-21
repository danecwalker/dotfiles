local ok, neocodeium = pcall(require, "neocodeium")
if not ok then
  return
end

neocodeium.setup({
  filter = function()
    local blink_ok, blink = pcall(require, "blink.cmp")
    return not (blink_ok and blink.is_visible())
  end,
})

local map = vim.keymap.set

map("i", "<A-y>", neocodeium.accept, { desc = "Accept AI suggestion" })
map("i", "<A-l>", neocodeium.accept_line, { desc = "Accept AI suggestion line" })
map("i", "<A-]>", function()
  neocodeium.cycle_or_complete()
end, { desc = "Next AI suggestion" })
map("i", "<A-[>", function()
  neocodeium.cycle_or_complete(-1)
end, { desc = "Previous AI suggestion" })
map("i", "<A-e>", neocodeium.clear, { desc = "Dismiss AI suggestion" })
