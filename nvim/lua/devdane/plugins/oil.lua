-- Edit your filesystem like a buffer. `-` opens parent dir (see keymaps.lua).
require("oil").setup({
  default_file_explorer = true,        -- replace netrw
  delete_to_trash = true,              -- safer than rm
  skip_confirm_for_simple_edits = true,
  view_options = {
    show_hidden = true,                -- show dotfiles by default
  },
  float = { border = "rounded" },
  lsp_file_methods = {
    autosave_changes = true,           -- apply LSP rename refactors on save
  },
})
