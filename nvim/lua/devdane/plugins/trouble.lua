-- Pretty list for diagnostics, LSP references, quickfix, etc.
require("trouble").setup()

local map = vim.keymap.set
map("n", "<leader>xx", "<Cmd>Trouble diagnostics toggle<CR>",              { desc = "Trouble: workspace diagnostics" })
map("n", "<leader>xX", "<Cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Trouble: buffer diagnostics" })
map("n", "<leader>xs", "<Cmd>Trouble symbols toggle<CR>",                  { desc = "Trouble: document symbols" })
map("n", "<leader>xr", "<Cmd>Trouble lsp toggle<CR>",                      { desc = "Trouble: LSP references" })
map("n", "<leader>xq", "<Cmd>Trouble qflist toggle<CR>",                   { desc = "Trouble: quickfix" })
