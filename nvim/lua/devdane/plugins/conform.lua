-- Formatter runner. `format_on_save` runs the first available formatter for
-- the buffer's filetype. Install formatters via Mason (e.g. `:MasonInstall
-- stylua prettier`).
require("conform").setup({
  formatters_by_ft = {
    lua        = { "stylua" },
    python     = { "ruff_format" },
    rust       = { "rustfmt" },
    javascript = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    json       = { "prettierd", "prettier", stop_after_first = true },
    yaml       = { "prettierd", "prettier", stop_after_first = true },
    markdown   = { "prettierd", "prettier", stop_after_first = true },
    css        = { "prettierd", "prettier", stop_after_first = true },
    html       = { "prettierd", "prettier", stop_after_first = true },
    sh         = { "shfmt" },
  },
  format_on_save = {
    timeout_ms = 1000,
    lsp_format = "fallback", -- use LSP formatter if no conform formatter configured
  },
})

vim.keymap.set({ "n", "v" }, "<leader>lf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer/range" })
