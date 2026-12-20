-- Formatter runner. Formatters per filetype come from lua/devdane/langs.lua.
-- `format_on_save` runs the first available formatter, falling back to LSP
-- (e.g. `zls` / `zig fmt`). Install formatters via `:Mason`.
require("conform").setup({
  formatters_by_ft = require("devdane.langs").formatters_by_ft(),
  formatters = {
    -- gofmt always emits tabs; expand them to match expandtab / 2-space indent.
    expand_tabs = {
      command = "expand",
      args = { "-t", "2" },
      stdin = true,
    },
  },
  format_on_save = {
    timeout_ms = 1000,
    lsp_format = "fallback",
  },
})

vim.keymap.set({ "n", "v" }, "<leader>lf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer/range" })
