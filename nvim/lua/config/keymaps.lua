local map = vim.keymap.set
local opts = { silent = true }

map("n", "<esc>", "<cmd>nohlsearch<cr>", opts)
map("i", "jk", "<esc>", opts)

map("n", "<leader>w", "<cmd>write<cr>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })

map("n", "<leader>y", '"+yy', { desc = "Yank line to system clipboard" })
map("v", "<leader>y", '"+y', { desc = "Yank selection to system clipboard" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })

map("n", "<leader>fb", function()
  local items = {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(b) and vim.bo[b].buflisted then
      local name = vim.api.nvim_buf_get_name(b)
      table.insert(items, {
        buf = b,
        name = name ~= "" and vim.fn.fnamemodify(name, ":~:.") or "[No Name]",
      })
    end
  end
  vim.ui.select(items, {
    prompt = "Buffers",
    format_item = function(item)
      return item.name
    end,
  }, function(choice)
    if choice then
      vim.api.nvim_set_current_buf(choice.buf)
    end
  end)
end, { desc = "Switch buffer" })

map("n", "<leader>fd", function()
  vim.diagnostic.setqflist()
end, { desc = "Workspace diagnostics" })

map("n", "<leader>fh", ":help ", { desc = "Search help" })

map("n", "<c-h>", "<c-w>h", { desc = "Focus left window" })
map("n", "<c-j>", "<c-w>j", { desc = "Focus lower window" })
map("n", "<c-k>", "<c-w>k", { desc = "Focus upper window" })
map("n", "<c-l>", "<c-w>l", { desc = "Focus right window" })
