-- Completion engine. Defaults are sensible; we only customize keymaps and
-- enable LSP + path + snippet + buffer sources.
require("blink.cmp").setup({
  keymap = { preset = "default" }, -- <C-space> open, <C-n>/<C-p> navigate, <CR> accept
  appearance = { nerd_font_variant = "mono" },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 200 },
  },
  signature = { enabled = true }, -- show fn signature popup while typing args
})
