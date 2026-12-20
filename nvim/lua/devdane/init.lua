-- Entry point for the entire config. Load order matters:
--   1. options/keymaps before plugins so leader/UI are set when plugins read them
--   2. pack.add (declares plugins) before any require of plugin code
--   3. lsp last so plugin capabilities (blink.cmp) are available
require("devdane.options")
require("devdane.keymaps")
require("devdane.autocmds")
require("devdane.pack")

require("devdane.plugins.moonfly")
require("devdane.plugins.treesitter")
require("devdane.plugins.surround")
require("devdane.plugins.pick")
require("devdane.plugins.oil")
require("devdane.plugins.lualine")
require("devdane.plugins.gitsigns")
require("devdane.plugins.autopairs")
require("devdane.plugins.trouble")
require("devdane.plugins.fff")
require("devdane.plugins.conform")
require("devdane.plugins.blink")
require("devdane.plugins.pear")
require("devdane.plugins.fidget")
require("devdane.plugins.dap")
require("devdane.plugins.lazydev")

require("devdane.lsp")
