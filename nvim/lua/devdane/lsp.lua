-- LSP wiring. Uses Mason to install servers and nvim 0.11+ `vim.lsp.enable`
-- to activate them. Per-server config (root_markers, settings, …) lives in
-- `lsp/<server>.lua` on the runtimepath if you need to override defaults.

require("mason").setup({
  ui = { border = "rounded" },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = {
        command = "clippy",
        -- Workspace `deny` lints would fail upstream crates and stop cargo
        -- before dependents get checked; downgrade to warnings in-editor.
        -- CI still enforces `deny`.
        extraArgs = { "--cap-lints", "warn" },
      },
    },
  },
})

-- Advertise blink.cmp's completion capabilities (snippets, resolve, etc.) to all servers.
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--header-insertion=iwyu",
    "--function-arg-placeholders=0",
    "--all-scopes-completion",
    "--pch-storage=memory",
    "-j=4",
  },
})

-- Servers to enable. Install with `:Mason` if missing.
vim.lsp.enable({
  "lua_ls",
  "ts_ls",
  "rust_analyzer",
  "basedpyright",
  "ruff",
  "tailwindcss",
  "cssls",
  "html",
  "jsonls",
  "bashls",
  "gopls",
  "clangd",      -- C/C++ (Mason clangd shadows /usr/bin/clangd; newer LLVM)
  "cmake",       -- CMakeLists.txt completion/diagnostics
  "systemd_lsp", -- .service/.timer unit files
})

-- Diagnostics: prefer virtual text inline, with rounded float for details.
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = "rounded", source = "if_many" },
})

-- Buffer-local LSP keymaps; only attached for buffers with an active client.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("devdane.lsp", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
    end

    map("gd", vim.lsp.buf.definition, "LSP: definition")
    map("gD", vim.lsp.buf.declaration, "LSP: declaration")
    map("gr", vim.lsp.buf.references, "LSP: references")
    map("gi", vim.lsp.buf.implementation, "LSP: implementation")
    map("gy", vim.lsp.buf.type_definition, "LSP: type definition")
    map("K", vim.lsp.buf.hover, "LSP: hover")
    map("<leader>rn", vim.lsp.buf.rename, "LSP: rename")
    map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
    -- Formatting is owned by conform.lua (<leader>lf); its lsp_format =
    -- "fallback" already routes to the LSP when no conform formatter exists.

    -- clangd inlay hints (parameter names, type/chained-call hints).
    if args.data and args.data.client_id then
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if client and client.name == "clangd" and client:supports_method("textDocument/inlayHint") then
        vim.lsp.inlay_hint.enable(true, { bufnr = buf })
      end
    end
  end,
})

-- Neovim only detects systemd units under systemd dirs; map the extensions
-- so unit files anywhere get the `systemd` filetype (syntax + systemd_lsp).
vim.filetype.add({
  extension = {
    service = "systemd",
    timer = "systemd",
    socket = "systemd",
    mount = "systemd",
    automount = "systemd",
    path = "systemd",
    target = "systemd",
    slice = "systemd",
    scope = "systemd",
  },
})
