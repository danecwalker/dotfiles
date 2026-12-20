-- General picker. Used for open buffers and as vim.ui.select (DAP attach,
-- Mason choices, spell, …). File/grep stay on fff (`ff` / `fg`).
require("mini.pick").setup({
  window = {
    config = function()
      return { border = "rounded" }
    end,
  },
})

vim.keymap.set("n", "<leader><leader>", function()
  require("mini.pick").builtin.buffers()
end, { desc = "Pick buffer" })
