vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(event)
    local name = event.data.spec.name
    local kind = event.data.kind

    if name == "fff.nvim" and (kind == "install" or kind == "update") then
      if not event.data.active then
        vim.cmd.packadd("fff.nvim")
      end

      require("fff.download").download_or_build_binary()
    end
  end,
})

vim.pack.add({
  { src = "https://github.com/bluz71/vim-moonfly-colors", name = "vim-moonfly-colors" },
  { src = "https://github.com/stevearc/conform.nvim", name = "conform.nvim" },
  { src = "https://github.com/dmtrKovalenko/fff.nvim", name = "fff.nvim" },
  { src = "https://github.com/hedyhli/outline.nvim", name = "outline.nvim" },
  { src = "https://github.com/mason-org/mason.nvim", name = "mason.nvim" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim", name = "mason-lspconfig.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig", name = "nvim-lspconfig" },
  { src = "https://github.com/stevearc/oil.nvim", name = "oil.nvim" },
  { src = "https://github.com/nvim-lualine/lualine.nvim", name = "lualine.nvim" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter", version = "main" },
  { src = "https://github.com/Saghen/blink.cmp", name = "blink.cmp", version = vim.version.range("1") },
  { src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns.nvim" },
  { src = "https://github.com/windwp/nvim-autopairs", name = "nvim-autopairs" },
  { src = "https://github.com/HiPhish/rainbow-delimiters.nvim", name = "rainbow-delimiters.nvim" },
  { src = "https://github.com/monkoose/neocodeium", name = "neocodeium" },
})

require("plugins.moonfly")
require("plugins.blink")
require("plugins.conform")
require("plugins.fff")
require("plugins.mason")
require("plugins.outline")
require("plugins.oil")
require("plugins.lualine")
require("plugins.treesitter")
require("plugins.gitsigns")
require("plugins.autopairs")
require("plugins.rainbow")
require("plugins.neocodeium")

vim.api.nvim_create_user_command("PackUpdate", function()
  vim.pack.update()
end, { desc = "Update plugins managed by vim.pack" })
