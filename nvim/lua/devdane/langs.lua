-- Single source of truth for language tooling.
-- Adding a language usually means adding one entry here (then installing its
-- binary via `:Mason`, or Homebrew for version-coupled tools like `zls`).
--
-- Fields (all optional):
--   parsers    string[]  nvim-treesitter parsers to install
--   filetypes  string[]  FileType patterns to highlight (defaults to `parsers`)
--   lsp        string[]  nvim-lspconfig server names to enable
--   lsp_config table     map of server_name -> vim.lsp.config(name, opts) table
--   formatters table     conform.nvim formatter list (applied to `format_fts` or `filetypes`)
--   format_fts string[]  subset of filetypes that receive `formatters`

local prettier = { "prettierd", "prettier", stop_after_first = true }

local langs = {
  lua = {
    parsers = { "lua" },
    lsp = { "lua_ls" },
    lsp_config = {
      -- LuaJIT + don't nag about third-party libs. Workspace libraries for
      -- this nvim config come from lazydev.nvim.
      lua_ls = {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false },
          },
        },
      },
    },
    formatters = { "stylua" },
  },

  zig = {
    parsers = { "zig" },
    lsp = { "zls" }, -- install via `brew install zls` to match zig version
    -- formatting falls back to zls (`zig fmt`) via conform lsp_format = "fallback"
  },

  rust = {
    parsers = { "rust" },
    lsp = { "rust_analyzer" },
    lsp_config = {
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            check = {
              command = "clippy",
              -- Workspace `deny` lints would fail upstream crates and stop cargo
              -- before dependents get checked; downgrade to warnings in-editor.
              extraArgs = { "--cap-lints", "warn" },
            },
          },
        },
      },
    },
    formatters = { "rustfmt" },
  },

  go = {
    parsers = { "go" },
    lsp = { "gopls" },
    formatters = { "gofmt", "expand_tabs" },
  },

  python = {
    parsers = { "python" },
    lsp = { "pyright", "ruff" },
    formatters = { "ruff_format" },
  },

  c_cpp = {
    parsers = { "c", "cpp" },
    lsp = { "clangd" },
    lsp_config = {
      clangd = {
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
      },
    },
    formatters = { "clang-format" },
  },

  cmake = {
    parsers = { "cmake" },
    lsp = { "cmake" },
    formatters = { "cmake_format" },
  },

  typescript = {
    parsers = { "typescript", "tsx", "javascript" },
    filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    lsp = { "ts_ls", "tailwindcss", "emmet_language_server" },
    formatters = prettier,
  },

  svelte = {
    parsers = { "svelte" },
    lsp = { "svelte" },
    formatters = { "prettierd", "prettier", "svelte-language-server", stop_after_first = true },
  },

  html = {
    parsers = { "html" },
    lsp = { "html" },
    formatters = prettier,
  },

  css = {
    parsers = { "css" },
    lsp = { "cssls" },
    formatters = prettier,
  },

  json = {
    parsers = { "json" },
    lsp = { "jsonls" },
    formatters = prettier,
  },

  yaml = {
    parsers = { "yaml" },
    formatters = prettier,
  },

  markdown = {
    parsers = { "markdown", "markdown_inline" },
    filetypes = { "markdown" },
    formatters = prettier,
  },

  bash = {
    parsers = { "bash" },
    filetypes = { "bash", "sh" },
    lsp = { "bashls" },
    formatters = { "shfmt" },
    format_fts = { "sh" },
  },

  -- Syntax-only languages (no LSP / formatter).
  misc = {
    parsers = { "vim", "vimdoc", "query", "toml", "fish", "make" },
    filetypes = { "vim", "query", "toml", "fish", "make" },
  },
}

local function append_unique(list, seen, items)
  if not items then return end
  for _, item in ipairs(items) do
    if not seen[item] then
      seen[item] = true
      list[#list + 1] = item
    end
  end
end

local M = { langs = langs }

function M.parsers()
  local out, seen = {}, {}
  for _, lang in pairs(langs) do
    append_unique(out, seen, lang.parsers)
  end
  return out
end

function M.filetypes()
  local out, seen = {}, {}
  for _, lang in pairs(langs) do
    append_unique(out, seen, lang.filetypes or lang.parsers)
  end
  return out
end

function M.lsp_servers()
  local out, seen = {}, {}
  for _, lang in pairs(langs) do
    append_unique(out, seen, lang.lsp)
  end
  return out
end

function M.lsp_configs()
  local out = {}
  for _, lang in pairs(langs) do
    if lang.lsp_config then
      for server, cfg in pairs(lang.lsp_config) do
        out[server] = cfg
      end
    end
  end
  return out
end

function M.formatters_by_ft()
  local out = {}
  for _, lang in pairs(langs) do
    if lang.formatters then
      for _, ft in ipairs(lang.format_fts or lang.filetypes or lang.parsers or {}) do
        out[ft] = lang.formatters
      end
    end
  end
  return out
end

return M
