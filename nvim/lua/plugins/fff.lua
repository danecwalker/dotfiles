local ok, fff = pcall(require, "fff")
if not ok then
  return
end

fff.setup({})

vim.keymap.set("n", "<leader>ff", function()
  fff.find_files()
end, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", function()
  fff.live_grep()
end, { desc = "Live grep" })
