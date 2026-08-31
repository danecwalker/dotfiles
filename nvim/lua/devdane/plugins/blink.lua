-- Completion engine. Defaults are sensible; we only customize keymaps and
-- enable LSP + path + snippet + buffer sources.
require("blink.cmp").setup({
  keymap = {
    preset = "super-tab",
    -- <Tab> priority: accept blink menu item -> accept AI ghost text ->
    -- forward snippet -> native Tab. Returning true from the function
    -- consumes the key so fallback doesn't also run.
    ["<Tab>"] = {
      "select_and_accept",
      function()
        local ok, neocodeium = pcall(require, "neocodeium")
        if ok and neocodeium.visible() then
          neocodeium.accept()
          return true
        end
      end,
      "snippet_forward",
      "fallback",
    },
  },
  appearance = { nerd_font_variant = "mono" },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 200 },
  },
  signature = { enabled = true }, -- show fn signature popup while typing args
  cmdline = { enabled = true },   -- ':' command completion, same super-tab keys
})
