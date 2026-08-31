-- AI (Codeium) ghost-text suggestions, restored from the pre-rewrite config.
-- Auth: reads api_key from ~/.codeium/config.json automatically (Windsurf
-- writes it there); the language server downloads on first use into
-- ~/.cache/neocodeium. Verify status with :NeoCodeium (or health check).
require("neocodeium").setup({
  -- Don't show ghost text while blink's completion menu is visible, so the
  -- two suggestion sources never fight for the same keystroke.
  filter = function()
    local blink_ok, blink = pcall(require, "blink.cmp")
    return not (blink_ok and blink.is_visible())
  end,
})

local map = vim.keymap.set

map("i", "<A-y>", require("neocodeium").accept, { desc = "AI: accept suggestion" })
map("i", "<A-l>", require("neocodeium").accept_line, { desc = "AI: accept line" })
map("i", "<A-]>", function()
  require("neocodeium").cycle_or_complete()
end, { desc = "AI: next suggestion" })
map("i", "<A-[>", function()
  require("neocodeium").cycle_or_complete(-1)
end, { desc = "AI: previous suggestion" })
map("i", "<A-e>", require("neocodeium").clear, { desc = "AI: dismiss suggestion" })
