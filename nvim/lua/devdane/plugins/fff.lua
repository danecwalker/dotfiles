-- Fast frecency-ranked file finder. Triggered with `ff` (see bottom).
-- A native binary backs the matcher; the PackChanged autocmd below builds it
-- the first time fff is installed/updated.
require("fff").setup({
  lazy_sync = true,
  debug = {
    enabled = false,
    show_scores = true, -- inline scores in the file list
  },
  git = {
    status_text_color = false, -- true to color filenames by git status
  },
})

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'fff.nvim' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then vim.cmd.packadd('fff.nvim') end
      require('fff.download').download_or_build_binary()
    end
  end,
})

vim.keymap.set('n', 'ff', function() require('fff').find_files() end, { desc = 'FFFind files' })

