-- Plugin manifest, managed by nvim 0.12+ `vim.pack`. Adding/removing entries
-- here installs/uninstalls on next start. Plugin-specific setup lives in
-- lua/devdane/plugins/<name>.lua and is required from lua/devdane/init.lua.

-- Post-install/update hooks. Registered *before* vim.pack.add because the
-- PackChanged events fire during add/update — a handler defined in the
-- plugin's own setup file (required after add) would miss its own install.
-- fff needs this: its native library must be downloaded/built right after
-- install, before plugins/fff.lua runs require("fff").setup().
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "fff.nvim" and (kind == "install" or kind == "update") then
      if not ev.data.active then vim.cmd.packadd("fff.nvim") end
      require("fff.download").download_or_build_binary()
    end
  end,
})

vim.pack.add({
  -- Colorscheme
  { src = "https://github.com/bluz71/vim-moonfly-colors" },

  -- Core: syntax, LSP, server installer
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },

  -- UI / editing
  { src = "https://github.com/stevearc/oil.nvim" },           -- file explorer as buffer
  { src = "https://github.com/nvim-tree/nvim-web-devicons" }, -- icons (used by oil/lualine)
  { src = "https://github.com/nvim-lualine/lualine.nvim" },   -- statusline
  { src = "https://github.com/lewis6991/gitsigns.nvim" },     -- gutter git signs
  { src = "https://github.com/windwp/nvim-autopairs" },       -- auto-close brackets
  { src = "https://github.com/folke/trouble.nvim" },          -- diagnostics list
  { src = "https://github.com/dmtrKovalenko/fff.nvim" },      -- fast file finder
  { src = "https://github.com/stevearc/conform.nvim" },       -- formatter runner
  { src = "https://github.com/saghen/blink.cmp" },            -- completion
  { src = "https://github.com/monkoose/neocodeium" },         -- AI (Codeium) ghost-text suggestions
  { src = "https://github.com/j-hui/fidget.nvim" },           -- LSP progress notifications
  { src = "https://github.com/chomosuke/typst-preview.nvim" },

  { src = "https://github.com/MunifTanjim/nui.nvim" },  -- UI lib (hardtime dependency)
  { src = "https://github.com/m4xshen/hardtime.nvim" }, -- blocks key-mashing; trains motions

  -- Debugging (nvim-dap is the client, codelldb the adapter for C/C++)
  { src = "https://github.com/mfussenegger/nvim-dap" },           -- debug adapter protocol client
  { src = "https://github.com/rcarriga/nvim-dap-ui" },            -- debug UI (scopes/watch/repl)
  { src = "https://github.com/nvim-neotest/nvim-nio" },           -- async lib required by dap-ui
  { src = "https://github.com/theHamsta/nvim-dap-virtual-text" }, -- inline variable values
  { src = "https://github.com/danecwalker/pear.nvim" },
})
