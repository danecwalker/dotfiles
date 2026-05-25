# nvim

Personal Neovim config. Targets nvim **0.12+** (uses `vim.pack` for plugin
management and `vim.lsp.enable` for LSP activation — no external plugin
manager required).

## Layout

```
init.lua                       -- entry point; requires devdane
lua/devdane/
├── init.lua                   -- load order: options → keymaps → pack → plugins → lsp
├── options.lua                -- editor options (leader, UI, indent, undo, …)
├── keymaps.lua                -- global, non-plugin keymaps
├── pack.lua                   -- plugin manifest (vim.pack.add)
├── lsp.lua                    -- mason + vim.lsp.enable + diagnostics + LspAttach maps
└── plugins/                   -- one file per plugin, named after the plugin
    ├── moonfly.lua            -- colorscheme
    ├── treesitter.lua         -- syntax / indent
    ├── oil.lua                -- file explorer (buffer-based)
    ├── lualine.lua            -- statusline
    ├── gitsigns.lua           -- gutter git signs + hunk maps
    ├── autopairs.lua          -- bracket auto-close
    ├── trouble.lua            -- diagnostics/quickfix list
    ├── fff.lua                -- fast file finder
    ├── conform.lua            -- formatter runner + format-on-save
    ├── blink.lua              -- completion
    └── fidget.lua             -- LSP progress toasts
```

## Plugins

| Plugin                | Purpose                            |
| --------------------- | ---------------------------------- |
| moonfly               | Colorscheme                        |
| nvim-treesitter       | Syntax highlighting / indent       |
| nvim-lspconfig        | LSP server configs                 |
| mason.nvim            | LSP/formatter installer (`:Mason`) |
| oil.nvim              | Edit filesystem as a buffer        |
| nvim-web-devicons     | Filetype icons                     |
| lualine.nvim          | Statusline                         |
| gitsigns.nvim         | Git hunks in signcolumn            |
| nvim-autopairs        | Auto-close brackets/quotes         |
| trouble.nvim          | Diagnostics / refs UI              |
| fff                   | Fast frecency file finder          |
| conform.nvim          | Formatter runner                   |
| blink.cmp             | Completion engine                  |
| fidget.nvim           | LSP progress notifications         |

## Keybindings

`<leader>` is **Space**.

### Global

| Key         | Action                         |
| ----------- | ------------------------------ |
| `-`         | Open parent dir in Oil         |
| `ff`        | Find files (fff)               |
| `<leader>w` | Write buffer                   |
| `<leader>q` | Quit window                    |
| `<leader>Q` | Write all & quit               |
| `<leader>y` | Yank to system clipboard       |
| `<leader>v` | Edit `$MYVIMRC`                |
| `<leader>r` | Reload current file from disk  |
| `<Esc>`     | Clear search highlight         |
| `<C-d>/u>`  | Half-page jump, recentered     |
| `n / N`     | Next/prev search, recentered   |
| `<M-h/j/k/l>` | Resize window                |
| `<C-q>`     | Open quickfix                  |
| `[d / ]d`   | Prev / next diagnostic         |
| `<leader>e` | Show diagnostic float          |

### LSP (active on `LspAttach`)

| Key            | Action            |
| -------------- | ----------------- |
| `gd / gD`      | Definition / declaration |
| `gr`           | References        |
| `gi`           | Implementation    |
| `gy`           | Type definition   |
| `K`            | Hover             |
| `<leader>rn`   | Rename            |
| `<leader>ca`   | Code action       |
| `<leader>lf`   | Format buffer     |

### Git (gitsigns, in tracked buffers)

| Key            | Action            |
| -------------- | ----------------- |
| `]c / [c`      | Next / prev hunk  |
| `<leader>hs`   | Stage hunk        |
| `<leader>hr`   | Reset hunk        |
| `<leader>hp`   | Preview hunk      |
| `<leader>hb`   | Blame line (full) |

### Trouble

| Key            | Action                  |
| -------------- | ----------------------- |
| `<leader>xx`   | Workspace diagnostics   |
| `<leader>xX`   | Buffer diagnostics      |
| `<leader>xs`   | Document symbols        |
| `<leader>xr`   | LSP references          |
| `<leader>xq`   | Quickfix                |

## Adding a plugin

1. Append the repo URL to `lua/devdane/pack.lua`.
2. Create `lua/devdane/plugins/<name>.lua` with the plugin's `setup{...}`.
3. Require it from `lua/devdane/init.lua` (order matters for colorscheme/LSP).

Restart nvim; `vim.pack` will clone the plugin on first load.

## Adding an LSP server

1. `:Mason` → install the server binary.
2. Add the server's lspconfig name to the list in `lua/devdane/lsp.lua`.

Per-server overrides go in a file named `lsp/<server>.lua` on the
runtimepath (nvim 0.11+ convention).
