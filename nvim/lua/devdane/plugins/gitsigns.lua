-- Git hunks in the sign column + `]c` / `[c` to jump between them.
require("gitsigns").setup({
  signcolumn = true,
  current_line_blame = false, -- toggle with :Gitsigns toggle_current_line_blame
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
    end
    map("]c", function() gs.nav_hunk("next") end, "Git: next hunk")
    map("[c", function() gs.nav_hunk("prev") end, "Git: prev hunk")
    map("<leader>hs", gs.stage_hunk,       "Git: stage hunk")
    map("<leader>hr", gs.reset_hunk,       "Git: reset hunk")
    map("<leader>hp", gs.preview_hunk,     "Git: preview hunk")
    map("<leader>hb", function() gs.blame_line({ full = true }) end, "Git: blame line")
  end,
})
