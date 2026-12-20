-- Git hunks in the sign column + `]c` / `[c` to jump between them.
require("gitsigns").setup({
  signcolumn = true,
  current_line_blame_opts = { delay = 300 },
  current_line_blame = false, -- toggle with <leader>ht
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    map("n", "]c", function() gs.nav_hunk("next") end, "Git: next hunk")
    map("n", "[c", function() gs.nav_hunk("prev") end, "Git: prev hunk")

    map("n", "<leader>hs", gs.stage_hunk, "Git: stage hunk")
    map("v", "<leader>hs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: stage hunk")
    map("n", "<leader>hr", gs.reset_hunk, "Git: reset hunk")
    map("v", "<leader>hr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: reset hunk")
    map("n", "<leader>hp", gs.preview_hunk, "Git: preview hunk")
    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Git: blame line")
    map("n", "<leader>hB", gs.blame, "Git: blame file")
    map("n", "<leader>ht", gs.toggle_current_line_blame, "Git: toggle inline blame")
    map("n", "<leader>hd", gs.diffthis, "Git: diff this")
    if gs.undo_stage_hunk then
      map("n", "<leader>hu", gs.undo_stage_hunk, "Git: undo stage hunk")
    end
  end,
})
