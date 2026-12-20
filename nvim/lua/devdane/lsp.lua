-- LSP wiring. Servers and per-server overrides come from lua/devdane/langs.lua;
-- base definitions come from nvim-lspconfig, binaries from `:Mason` (or
-- Homebrew for version-coupled tools like `zls`).
local langs = require("devdane.langs")

require("mason").setup({
  ui = { border = "rounded" },
})

-- Advertise blink.cmp's completion capabilities (snippets, resolve, etc.) to all servers.
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

for server, cfg in pairs(langs.lsp_configs()) do
  vim.lsp.config(server, cfg)
end

vim.lsp.enable(langs.lsp_servers())

-- Diagnostics: prefer virtual text inline, with rounded float for details.
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = "rounded", source = "if_many" },
})

local function switch_source_header(buf)
  local client = vim.lsp.get_clients({ bufnr = buf, name = "clangd" })[1]
  if not client then
    vim.notify("clangd not attached", vim.log.levels.WARN)
    return
  end
  client:request("textDocument/switchSourceHeader", {
    uri = vim.uri_from_bufnr(buf),
  }, function(err, result)
    if err then
      vim.notify(tostring(err.message or err), vim.log.levels.ERROR)
      return
    end
    if not result or result == "" then
      vim.notify("no corresponding source/header", vim.log.levels.INFO)
      return
    end
    vim.cmd.edit(vim.uri_to_fname(result))
  end, buf)
end

-- Buffer-local LSP keymaps; only attached for buffers with an active client.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("devdane.lsp", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "LSP: definition")
    map("n", "gD", vim.lsp.buf.declaration, "LSP: declaration")
    map("n", "gr", vim.lsp.buf.references, "LSP: references")
    map("n", "gi", vim.lsp.buf.implementation, "LSP: implementation")
    map("n", "gy", vim.lsp.buf.type_definition, "LSP: type definition")
    map("n", "K", vim.lsp.buf.hover, "LSP: hover")
    map("n", "<leader>rn", vim.lsp.buf.rename, "LSP: rename")
    map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
    map("n", "<leader>ih", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
    end, "LSP: toggle inlay hints")
    -- Formatting is owned by conform.lua (<leader>lf); its lsp_format =
    -- "fallback" already routes to the LSP when no conform formatter exists.

    local client = args.data and args.data.client_id and vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = buf })
    end
    if client and client.name == "clangd" then
      map("n", "gs", function() switch_source_header(buf) end, "LSP: switch source/header")
    end
  end,
})
