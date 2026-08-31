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
