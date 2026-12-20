-- Treesitter highlighting + indent, textobjects, and sticky context.
-- Languages come from lua/devdane/langs.lua. Install/update parsers with
-- `:TSInstall <lang>` or `:TSUpdate`.
local langs = require("devdane.langs")

require("nvim-treesitter").setup()

-- Async no-op if already present.
require("nvim-treesitter").install(langs.parsers())

-- Start treesitter highlighting for filetypes we actually edit. Listing
-- explicitly avoids paying the parse cost for huge files of unknown types.
vim.api.nvim_create_autocmd("FileType", {
  pattern = langs.filetypes(),
  callback = function() pcall(vim.treesitter.start) end,
})

-- Syntax-aware text objects (main-branch API; keymaps are not auto-created).
require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true,
    selection_modes = {
      ["@parameter.outer"] = "v",
      ["@function.outer"] = "V",
      ["@class.outer"] = "V",
    },
  },
  move = { set_jumps = true },
})

local sel = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")
local swap = require("nvim-treesitter-textobjects.swap")

local function sel_map(lhs, query)
  vim.keymap.set({ "x", "o" }, lhs, function()
    sel.select_textobject(query, "textobjects")
  end, { desc = "TS: " .. query })
end

sel_map("af", "@function.outer")
sel_map("if", "@function.inner")
sel_map("ac", "@class.outer")
sel_map("ic", "@class.inner")
sel_map("aa", "@parameter.outer")
sel_map("ia", "@parameter.inner")

local function move_map(lhs, fn, query, desc)
  vim.keymap.set({ "n", "x", "o" }, lhs, function()
    fn(query, "textobjects")
  end, { desc = desc })
end

move_map("]m", move.goto_next_start, "@function.outer", "TS: next function")
move_map("[m", move.goto_previous_start, "@function.outer", "TS: prev function")
move_map("]M", move.goto_next_end, "@function.outer", "TS: next function end")
move_map("[M", move.goto_previous_end, "@function.outer", "TS: prev function end")
-- ]c/[c stay with gitsigns hunks; class jumps use C.
move_map("]C", move.goto_next_start, "@class.outer", "TS: next class")
move_map("[C", move.goto_previous_start, "@class.outer", "TS: prev class")

vim.keymap.set("n", "<leader>a", function()
  swap.swap_next("@parameter.inner")
end, { desc = "TS: swap param next" })
vim.keymap.set("n", "<leader>A", function()
  swap.swap_previous("@parameter.inner")
end, { desc = "TS: swap param prev" })

-- Repeat last textobject move with ; / , and make f/t repeatable the same way.
local ts_repeat = require("nvim-treesitter-textobjects.repeatable_move")
vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat.repeat_last_move_next)
vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat.repeat_last_move_previous)
vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat.builtin_f_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat.builtin_F_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat.builtin_t_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat.builtin_T_expr, { expr = true })

require("treesitter-context").setup({
  max_lines = 3,
  multiline_threshold = 1,
  separator = nil,
})
