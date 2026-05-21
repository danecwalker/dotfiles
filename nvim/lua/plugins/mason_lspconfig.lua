local ok, mason_lspconfig = pcall(require, "mason-lspconfig")
if not ok then
  return
end

local servers = {
  "bashls",
  "clangd",
  "gopls",
  "jsonls",
  "lua_ls",
  "pyright",
  "ts_ls",
  "yamlls",
}

mason_lspconfig.setup({
  ensure_installed = servers,
  automatic_enable = servers,
})
