local ok, blink = pcall(require, "blink.cmp")
if not ok then
  return
end

blink.setup({
  keymap = {
    preset = "super-tab",
    ["<Tab>"] = {
      "select_and_accept",
      function()
        local ok2, neocodeium = pcall(require, "neocodeium")
        if ok2 and neocodeium.visible() then
          neocodeium.accept()
          return true
        end
      end,
      "snippet_forward",
      "fallback",
    },
  },
  appearance = {
    nerd_font_variant = "normal",
  },
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 300,
    },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})
