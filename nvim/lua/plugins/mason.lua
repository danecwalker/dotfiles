local ok, mason = pcall(require, "mason")
if not ok then
  return
end

mason.setup({
  PATH = "prepend",
  ui = {
    border = "rounded",
  },
})

vim.keymap.set("n", "<leader>m", "<cmd>Mason<cr>", { desc = "Open Mason" })
