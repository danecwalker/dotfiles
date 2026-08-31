-- Fast frecency-ranked file finder. Triggered with `ff` (see bottom).
-- A native binary backs the matcher; its install/update build hook lives in
-- pack.lua (it must be registered before vim.pack.add to see PackChanged).
require("fff").setup({
  lazy_sync = true,
  debug = {
    enabled = false,
    show_scores = true, -- inline scores in the file list
  },
  git = {
    status_text_color = false, -- true to color filenames by git status
  },
  -- Map the panel bg to Normal so it matches the moonfly editor background
  -- (NormalFloat/FloatBorder are #212121, lighter than the #080808 normal bg).
  -- FloatBorderTransparent is moonfly's border-on-editor-bg style (#2e2e2e on #080808).
  hl = { winhl = 'Normal:Normal,FloatBorder:FloatBorderTransparent,FloatTitle:Title' },
})

vim.keymap.set('n', 'ff', function() require('fff').find_files() end, { desc = 'FFFind files' })
vim.keymap.set('n', 'fg', function() require('fff').live_grep({ grep = { modes = { 'fuzzy', 'regex', 'plain' } } }) end,
  { desc = 'FFFind grep' })
