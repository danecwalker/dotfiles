-- Completion engine. Defaults are sensible; we only customize keymaps and
-- enable LSP + path + snippet + buffer sources.
require("blink.cmp").setup({
  keymap = {
    preset = "super-tab",
  },
  appearance = { nerd_font_variant = "mono" },
  sources = {
    default = { "lazydev", "lsp", "path", "snippets", "buffer" },
    providers = {
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        score_offset = 100,
      },
    },
  },
  completion = {
    menu = {
      border = "rounded",
      winblend = 0,
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      window = {
        border = "rounded",
        winblend = 0,
      },
    },
  },
  signature = {
    enabled = true, -- show fn signature popup while typing args
    window = {
      border = "rounded",
      winblend = 0,
    },
  },
  cmdline = { enabled = true },   -- ':' command completion, same super-tab keys
})
