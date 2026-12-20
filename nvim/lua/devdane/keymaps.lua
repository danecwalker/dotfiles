-- Keymaps not tied to a specific plugin. Plugin-specific maps live with
-- their setup (e.g. fff.lua defines `ff`).
local map = vim.keymap.set

-- File explorer (Oil): "-" jumps to parent dir, mirroring `cd ..`.
map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Write / quit shortcuts under <leader>.
map("n", "<leader>w", "<Cmd>update<CR>", { desc = "Write buffer" })
map("n", "<leader>q", "<Cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>Q", "<Cmd>wqa<CR>", { desc = "Write all & quit" })

-- Clear search highlight on <Esc>.
map("n", "<Esc>", "<Cmd>nohlsearch<CR>", { silent = true })

-- Center cursor after half-page jumps and search-next.
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Keep selection after indent in visual mode.
map("v", "<", "<gv")
map("v", ">", ">gv")

-- System clipboard yank / paste.
map({ "n", "v", "x" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map({ "n", "v", "x" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
map("n", "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- Edit / reload config quickly.
map("n", "<leader>v", "<Cmd>edit $MYVIMRC<CR>", { desc = "Edit init.lua" })
map("n", "<leader>r", "<Cmd>edit!<CR>", { desc = "Reload current file" })

-- Window resize with Alt-h/j/k/l.
map("n", "<M-h>", "<Cmd>vertical resize -2<CR>")
map("n", "<M-l>", "<Cmd>vertical resize +2<CR>")
map("n", "<M-j>", "<Cmd>resize -2<CR>")
map("n", "<M-k>", "<Cmd>resize +2<CR>")

-- Quickfix.
map("n", "<C-q>", "<Cmd>copen<CR>", { silent = true })

-- Terminal: <Esc> drops to normal-mode in :term.
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: leave insert" })

-- Diagnostics navigation (LSP-agnostic; works without an LspAttach).
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Prev diagnostic" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- Build. `:make` uses 'makeprg' (autocmds.lua switches C/C++ projects with a
-- CMakeLists.txt to `cmake --build build`); errors land in the quickfix.
map("n", "<leader>mk", "<Cmd>make<CR>", { desc = "Build (:make)" })
map("n", "<leader>mc", "<Cmd>split term://cmake -S . -B build<CR>", { desc = "CMake: configure build dir" })
