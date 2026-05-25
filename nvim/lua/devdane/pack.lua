-- Plugin manifest, managed by nvim 0.12+ `vim.pack`. Adding/removing entries
-- here installs/uninstalls on next start. Plugin-specific setup lives in
-- lua/devdane/plugins/<name>.lua and is required from lua/devdane/init.lua.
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
  { src = "https://github.com/dmtrKovalenko/fff" },           -- fast file finder
  { src = "https://github.com/stevearc/conform.nvim" },       -- formatter runner
  { src = "https://github.com/saghen/blink.cmp" },            -- completion
  { src = "https://github.com/j-hui/fidget.nvim" },           -- LSP progress notifications
  { src = "https://github.com/chomosuke/typst-preview.nvim" },
})
