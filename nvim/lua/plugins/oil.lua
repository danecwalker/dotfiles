local ok, oil = pcall(require, "oil")
if not ok then
  return
end

oil.setup({
  default_file_explorer = true,
  columns = { "permissions", "size", "mtime" },
  skip_confirm_for_simple_edits = true,
  watch_for_changes = true,
  view_options = {
    show_hidden = true,
  },
})

vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })
