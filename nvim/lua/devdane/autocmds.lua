-- Highlight yanked text.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("devdane.yank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- Restore cursor to the last position when reopening a file.
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("devdane.last_loc", { clear = true }),
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    if ft == "gitcommit" or ft == "gitrebase" or ft == "oil" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local n = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= n then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Keep buffers in sync when external tools edit files.
local group = vim.api.nvim_create_augroup("devdane_external_file_changes", { clear = true })

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = group,
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = group,
  callback = function()
    vim.notify("Buffer reloaded after external change", vim.log.levels.INFO)
  end,
})

-- Go spaces, belt-and-suspenders: g:go_recommended_style = 0 (options.lua)
-- already skips the runtime ftplugin's tab settings, but other tooling and
-- future runtime changes can reintroduce tabs — re-assert spaces after any
-- go/gomod ftplugin runs.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("devdane_spaces", { clear = true }),
  pattern = { "go", "gomod" },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2
  end,
})

-- Markdown: wrap at the window edge, on word boundaries. j/k move by screen
-- line so they still work on long paragraphs.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("devdane_markdown_wrap", { clear = true }),
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    vim.opt_local.colorcolumn = ""
    vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = true, silent = true, desc = "Down (wrapped)" })
    vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = true, silent = true, desc = "Up (wrapped)" })
  end,
})

-- C/C++: in CMake projects, `:make` should build the existing build/ dir
-- instead of running raw make. Plain Makefile projects keep the default.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("devdane_cpp_build", { clear = true }),
  pattern = { "c", "cpp", "objc", "cmake", "make" },
  callback = function()
    if vim.uv.fs_stat("CMakeLists.txt") then
      vim.bo.makeprg = "cmake --build build"
    end
  end,
})
