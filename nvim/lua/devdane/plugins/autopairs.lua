-- Auto-close brackets/quotes. Integrates with treesitter to avoid pairing
-- inside strings/comments.
require("nvim-autopairs").setup({
  check_ts = true,
})
