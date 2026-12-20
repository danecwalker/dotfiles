-- Editor options. Loaded before plugins so leader, UI, and indent rules
-- are in place when plugin specs read them.

-- Use Space as both global and local leader.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ---------- UI ----------
vim.o.termguicolors  = true            -- 24-bit colors
vim.o.number         = true            -- absolute number on the cursor line
vim.o.relativenumber = true            -- relative numbers elsewhere (easier jumps)
vim.o.cursorline     = true            -- highlight current line
vim.o.wrap           = false           -- never soft-wrap (markdown overrides this)
vim.o.scrolloff      = 10              -- keep 10 lines above/below cursor
vim.o.sidescrolloff  = 10
vim.o.splitbelow     = true            -- :split opens below
vim.o.splitright     = true            -- :vsplit opens right
vim.o.signcolumn     = "yes"           -- always show sign col (avoids text shift)
vim.o.showmatch      = true            -- briefly jump to matching bracket
vim.o.cmdheight      = 1
vim.o.showmode       = false           -- mode is shown by lualine
vim.o.pumheight      = 10              -- completion popup height
vim.o.pumblend       = 0               -- solid popup bg to match #080808 floats
vim.o.winblend       = 0
vim.o.winborder      = "rounded"       -- rounded borders on float windows (0.11+)
vim.o.conceallevel   = 0
vim.o.concealcursor  = ""
vim.o.synmaxcol      = 300             -- don't syntax-highlight crazy-long lines
vim.o.fillchars      = "eob: "         -- hide ~ on empty lines
vim.o.list           = true
vim.o.listchars      = "tab:» ,trail:·,nbsp:␣"
-- Completion menu behavior used by both nvim's built-in and blink.cmp.
vim.o.completeopt    = "menuone,popup,noinsert,noselect"

-- ---------- Indent ----------
vim.o.tabstop      = 2
vim.o.shiftwidth   = 2
vim.o.softtabstop  = 2
vim.o.expandtab    = true
vim.o.smartindent  = true
vim.o.autoindent   = true

-- Neovim's runtime ftplugin/go.vim sets noexpandtab unless this is off.
-- Must be set before a Go buffer loads.
vim.g.go_recommended_style = false

-- ---------- Search ----------
vim.o.ignorecase = true                -- case-insensitive…
vim.o.smartcase  = true                -- …unless query contains uppercase
vim.o.hlsearch   = true
vim.o.incsearch  = true

-- ---------- Persistence ----------
-- Persistent undo across restarts. Stored under XDG_STATE/nvim/undo.
local undodir = vim.fn.stdpath("state") .. "/undo"
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end

vim.o.backup        = false
vim.o.writebackup   = false
vim.o.swapfile      = false            -- undofile + git make swap redundant
vim.o.undofile      = true
vim.o.undodir       = undodir
vim.o.updatetime    = 300              -- faster CursorHold / gitsigns
vim.o.timeoutlen    = 500              -- mapped key sequence timeout
vim.o.ttimeoutlen   = 10
vim.o.autoread      = true
vim.o.autowrite     = false
vim.o.confirm       = true             -- ask instead of failing on :q with unsaved changes

-- ---------- Misc ----------
vim.o.errorbells = false
vim.o.backspace  = "indent,eol,start"
vim.o.autochdir  = false
vim.o.selection  = "inclusive"
vim.o.mouse      = "a"
