-- Treesitter for syntax highlighting.
-- Install/update parsers with `:TSInstall <lang>` or `:TSUpdate`.
require("nvim-treesitter").setup()

-- Auto-install parsers (async, no-op once present).
require("nvim-treesitter").install({
  "c", "cpp", "cmake", "make", "lua", "vim", "vimdoc", "bash", "fish",
  "rust", "python", "go", "typescript", "tsx", "javascript",
  "html", "css", "json", "yaml", "toml", "markdown", "markdown_inline",
})

-- Start treesitter highlighting for filetypes we actually edit. Listing
-- explicitly avoids paying the parse cost for huge files of unknown types.
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "lua", "rust", "python", "typescript", "typescriptreact",
    "javascript", "javascriptreact",
    "html", "css", "json", "yaml", "toml", "markdown",
    "bash", "sh", "fish", "go", "c", "cpp", "make", "cmake",
  },
  callback = function() pcall(vim.treesitter.start) end,
})
