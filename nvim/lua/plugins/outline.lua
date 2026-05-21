local ok, outline = pcall(require, "outline")
if not ok then
  return
end

outline.setup({
  outline_window = {
    position = "right",
    width = 60,
    relative_width = false,
    focus_on_open = false,
    auto_close = false,
    show_numbers = false,
    show_relative_numbers = false,
  },
  outline_items = {
    show_symbol_details = true,
    show_symbol_lineno = false,
  },
  symbols = {
    icon_source = nil,
    filter = {
      default = {
        "String",
        "Number",
        "Boolean",
        "Array",
        "Object",
        "Key",
        "Null",
        "EnumMember",
        exclude = true,
      },
    },
  },
  preview_window = {
    auto_preview = false,
    border = "rounded",
  },
})

vim.keymap.set("n", "<leader>a", "<cmd>Outline!<cr>", { desc = "Toggle symbol outline" })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("plugins.outline", { clear = true }),
  callback = function(event)
    local ignore = {
      help = true,
      man = true,
      markdown = true,
      oil = true,
      text = true,
    }

    if ignore[vim.bo[event.buf].filetype] then
      return
    end

    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(event.buf) and vim.api.nvim_get_current_buf() == event.buf then
        vim.cmd("OutlineOpen!")
      end
    end)
  end,
})
vim.api.nvim_create_autocmd("WinClosed", {
  group = vim.api.nvim_create_augroup("plugins.outline.autoclose", { clear = true }),
  callback = function()
    vim.schedule(function()
      local wins = vim.tbl_filter(function(w)
        return vim.api.nvim_win_get_config(w).relative == ""
      end, vim.api.nvim_list_wins())

      if #wins == 1 and vim.bo[vim.api.nvim_win_get_buf(wins[1])].filetype == "Outline" then
        vim.cmd("quit")
      end
    end)
  end,
})
