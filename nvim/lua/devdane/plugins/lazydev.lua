-- lua_ls workspace for Neovim config: only libraries that are actually
-- required in open lua files. Neovim runtime types are built-in on 0.10+.
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})
