-- Plugin manifest, managed by nvim 0.12+ `vim.pack`. Adding/removing entries
-- here installs/uninstalls on next start (run `vim.pack.del(...)` to prune
-- orphaned checkouts from disk). Plugin-specific setup lives in
-- lua/devdane/plugins/<name>.lua and is required from lua/devdane/init.lua.

-- Post-install/update hooks. Registered *before* vim.pack.add because the
-- PackChanged events fire during add/update — a handler defined in the
-- plugin's own setup file (required after add) would miss its own install.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "fff.nvim" and (kind == "install" or kind == "update") then
      if not ev.data.active then vim.cmd.packadd("fff.nvim") end
      require("fff.download").download_or_build_binary()
    elseif name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
      vim.cmd.TSUpdate()
    end
  end,
})

vim.pack.add({
  -- Colorscheme
  { src = "https://github.com/bluz71/vim-moonfly-colors" },

  -- Core: syntax, LSP, server installer
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  -- Must follow nvim-treesitter's `main` rewrite (master is frozen / old API).
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/folke/lazydev.nvim" }, -- lua_ls workspace for nvim config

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
  { src = "https://github.com/danecwalker/pear.nvim" },       -- AI pair programmer (local CLI subscriptions)
  { src = "https://github.com/j-hui/fidget.nvim" },           -- LSP progress notifications
  { src = "https://github.com/nvim-mini/mini.surround" },     -- sa/sd/sr surrounds
  { src = "https://github.com/nvim-mini/mini.pick" },         -- buffers + vim.ui.select

  -- Debugging (nvim-dap is the client, codelldb the adapter for C/C++/Rust)
  { src = "https://github.com/mfussenegger/nvim-dap" },           -- debug adapter protocol client
  { src = "https://github.com/rcarriga/nvim-dap-ui" },            -- debug UI (scopes/watch/repl)
  { src = "https://github.com/nvim-neotest/nvim-nio" },           -- async lib required by dap-ui
  { src = "https://github.com/theHamsta/nvim-dap-virtual-text" }, -- inline variable values
})
