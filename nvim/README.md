# nvim

Personal Neovim config. Targets nvim **0.12+** (uses `vim.pack` for plugin
management and `vim.lsp.enable` for LSP activation — no external plugin
manager required).

## Layout

```
init.lua                       -- entry point; requires devdane
lua/devdane/
├── init.lua                   -- load order: options → keymaps/autocmds → pack → plugins → lsp
├── options.lua                -- editor options (leader, UI, indent, undo, …)
├── keymaps.lua                -- global, non-plugin keymaps
├── autocmds.lua               -- global autocmds, including external file reloads
├── langs.lua                  -- single source of truth: parsers, filetypes, LSP, formatters
├── pack.lua                   -- plugin manifest (vim.pack.add)
├── lsp.lua                    -- mason + blink caps + vim.lsp.enable + LspAttach maps
└── plugins/                   -- one file per plugin, named after the plugin
    ├── moonfly.lua            -- colorscheme
    ├── treesitter.lua         -- syntax / textobjects / sticky context
    ├── surround.lua           -- mini.surround
    ├── pick.lua               -- mini.pick (buffers + vim.ui.select)
    ├── oil.lua                -- file explorer (buffer-based)
    ├── lualine.lua            -- statusline
    ├── gitsigns.lua           -- gutter git signs + hunk maps
    ├── autopairs.lua          -- bracket auto-close
    ├── trouble.lua            -- diagnostics/refs list
    ├── fff.lua                -- fast file finder
    ├── conform.lua            -- formatter runner + format-on-save
    ├── blink.lua              -- completion
    ├── fidget.lua             -- LSP progress toasts
    ├── pear.lua               -- AI pair programmer (Ambient Whisper + Sidecar)
    ├── lazydev.lua            -- lua_ls for this nvim config
    └── dap.lua                -- nvim-dap + codelldb debugging
```

## Plugins

| Plugin                        | Purpose                              |
| ----------------------------- | ------------------------------------ |
| moonfly                       | Colorscheme                          |
| nvim-treesitter               | Syntax highlighting / indent         |
| nvim-treesitter-textobjects   | `af`/`if` function, `aa`/`ia` args   |
| nvim-treesitter-context       | Sticky function header               |
| nvim-lspconfig                | LSP server configs                   |
| mason.nvim                    | LSP/formatter installer (`:Mason`)   |
| lazydev.nvim                  | lua_ls workspace for nvim config     |
| oil.nvim                      | Edit filesystem as a buffer          |
| nvim-web-devicons             | Filetype icons                       |
| lualine.nvim                  | Statusline                           |
| gitsigns.nvim                 | Git hunks in signcolumn              |
| nvim-autopairs                | Auto-close brackets/quotes           |
| trouble.nvim                  | Diagnostics / refs UI                |
| fff.nvim                      | Fast frecency file finder            |
| conform.nvim                  | Formatter runner                     |
| blink.cmp                     | Completion engine                    |
| pear.nvim                     | Local-CLI AI pair programmer         |
| fidget.nvim                   | LSP progress notifications           |
| mini.surround                 | Add/delete/replace surrounds         |
| mini.pick                     | Buffer picker + `vim.ui.select`      |
| nvim-dap (+ui, virtual-text)  | Debugging via codelldb               |

## Zig

`zls` is installed via Homebrew (`brew install zls`) to stay matched with
Homebrew's `zig` version. Config lives in `~/Library/Application Support/zls.json`
(check with `zls env`). Formatting runs automatically via `zls` (`zig fmt`)
through conform's `lsp_format = "fallback"`.

## C / C++

Toolchain lives in Mason (`:Mason`): `clangd` (shadows Apple's `/usr/bin/clangd`
inside nvim — newer LLVM), `clang-format`, `codelldb` (bundles lldb), and
`cmakelang` (`cmake-format`).

- **LSP / completion** — automatic: `clangd` attaches to `c`/`cpp` buffers with
  tuned flags (`--background-index`, `--clang-tidy`, detailed completions,
  `iwyu` header insertion). `gs` switches between a `.c`/`.cpp` and its header.
- **compile_commands.json** — add `set(CMAKE_EXPORT_COMPILE_COMMANDS ON)` to
  `CMakeLists.txt` (or configure with `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`), then
  symlink `ln -s build/compile_commands.json .` if needed. For plain Makefiles,
  use `bear -- make`.
- **Building** — `<leader>mk` runs `:make` (`cmake --build build` in CMake
  projects); `<leader>mc` configures `build/`.
- **Debugging** — `<leader>db` toggles a breakpoint, `<F5>` launches
  `codelldb` (prompts for executable). Also configured for Rust.

## Cheatsheet

`<leader>` is **Space**. Modes: **n** normal, **v/x** visual, **o** operator-pending,
**i** insert, **t** terminal.

### Files / search / buffers

| Key | Mode | What |
| --- | ---- | ---- |
| `-` | n | Oil: edit parent directory as a buffer |
| `ff` | n | fff: frecency-ranked file finder |
| `fg` | n | fff: live grep (fuzzy / regex / plain) |
| `<leader><leader>` | n | mini.pick: switch among open buffers |

### Buffer / windows / clipboard

| Key | Mode | What |
| --- | ---- | ---- |
| `<leader>w` | n | Write buffer (`:update`) |
| `<leader>q` | n | Quit window |
| `<leader>Q` | n | Write all & quit |
| `<leader>y` / `<leader>p` / `<leader>P` | n/v | System clipboard yank / paste / paste before |
| `<leader>v` | n | Edit `$MYVIMRC` |
| `<leader>r` | n | Reload current file (`:edit!`) |
| `<Esc>` | n | Clear search highlight |
| `<C-d>` / `<C-u>` | n | Half-page jump, recentered |
| `n` / `N` | n | Next / prev search, recentered |
| `<` / `>` | v | Indent / dedent keeping selection |
| `<M-h>` / `<M-l>` / `<M-j>` / `<M-k>` | n | Resize splits |
| `<C-q>` | n | Open quickfix |
| `<Esc>` | t | Terminal → normal mode |

### Diagnostics & Build

| Key | Mode | What |
| --- | ---- | ---- |
| `[d` / `]d` | n | Prev / next diagnostic |
| `<leader>e` | n | Float diagnostic on this line |
| `<leader>mk` | n | `:make` (CMake: `cmake --build build`) |
| `<leader>mc` | n | Configure `build/` (`cmake -S . -B build`) |

### LSP (only after a server attaches)

Code actions use `vim.lsp.buf.code_action` routed through `mini.pick`.
Inlay hints are enabled by default when supported (`<leader>ih` to toggle).

| Key | Mode | What |
| --- | ---- | ---- |
| `gd` | n | Go to definition |
| `gD` | n | Go to declaration |
| `gr` | n | References |
| `gi` | n | Implementations |
| `gy` | n | Type definition |
| `K` | n | Hover docs |
| `<leader>rn` | n | Rename symbol |
| `<leader>ca` | n/x | Code action (`mini.pick`) |
| `<leader>ih` | n | Toggle inlay hints |
| `gs` | n | clangd: source ↔ header |
| `<leader>lf` | n/v | Format buffer / range (conform, LSP fallback) |

### Completion (`blink.cmp`)

Uses the `super-tab` preset (`<Tab>` accepts item / jumps snippet / fallback).

### AI pair programmer (`pear.nvim`)

Uses local AI CLI subscriptions (`claude`, `codex`, `agy`, `opencode`, `grok`,
`copilot`, `gemini`, `ollama`). On-demand floating chat with context/diff preview.

| Key | Mode | What |
| --- | ---- | ---- |
| `<leader>ok` | n/x | Toggle floating chat (focuses prompt, attaches selection) |
| `<leader>or` | n/x | Review current buffer / selection in chat |
| `<leader>oa` | n | Apply latest suggested patch |

### Git (`gitsigns`)

| Key | Mode | What |
| --- | ---- | ---- |
| `]c` / `[c` | n | Next / prev hunk |
| `<leader>hs` / `<leader>hr` | n/v | Stage / reset hunk |
| `<leader>hu` | n | Undo stage hunk |
| `<leader>hp` | n | Preview hunk |
| `<leader>hb` | n | Blame line (full commit) |
| `<leader>hB` | n | Blame file |
| `<leader>ht` | n | Toggle inline blame |
| `<leader>hd` | n | Diff this buffer vs index |

### Trouble

| Key | Mode | What |
| --- | ---- | ---- |
| `<leader>xx` / `<leader>xX` | n | Workspace / buffer diagnostics |
| `<leader>xs` | n | Document symbols |
| `<leader>xr` | n | LSP references |
| `<leader>xq` | n | Quickfix list |

### Debug (`nvim-dap` + `codelldb`)

| Key | Mode | What |
| --- | ---- | ---- |
| `<F5>` / `<F10>` / `<F11>` / `<F12>` | n | Continue / over / into / out |
| `<leader>db` / `<leader>dB` | n | Breakpoint / conditional breakpoint |
| `<leader>dt` / `<leader>du` / `<leader>dr` | n | Terminate / toggle UI / REPL |
| `<leader>de` | n/v | Eval expression / selection |

### Surround (`mini.surround`) & Treesitter textobjects

- `sa` / `sd` / `sr` / `sf` / `sF` / `sh` — add, delete, replace, find, highlight pairs.
- `af`/`if` function, `ac`/`ic` class/struct, `aa`/`ia` parameter.
- `]m`/`[m`, `]M`/`[M`, `]C`/`[C` — function/class jumps.
- `<leader>a` / `<leader>A` — swap parameter next/prev.
- `;` / `,` — repeat last TS or `f`/`t` move.

## Adding a language / plugin

- **Language:** add one entry to `lua/devdane/langs.lua` (`parsers`, optional `filetypes`, `lsp`, `lsp_config`, `formatters`, `format_fts`), then install the binary via `:Mason` (or Homebrew for version-coupled tools like `zls`). `treesitter`, `conform`, and `lsp` all read from it automatically.
- **Plugin:** append to `lua/devdane/pack.lua`, add `lua/devdane/plugins/<name>.lua`, require from `lua/devdane/init.lua`.
