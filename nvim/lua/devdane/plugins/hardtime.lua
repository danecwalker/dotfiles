-- Discipline trainer: blocks mashing the same key (hjkl, arrows, …) and shows
-- hints pointing at the proper motion instead (w/b/e, f/t + ;/,, counts, %).
--
-- Defaults are kept deliberately (don't pass a partial disabled_filetypes —
-- tbl_deep_extend("force") would *replace* the default list, which already
-- excludes special buffers like oil, trouble, qf, help, mason, dapui, netrw).
-- Defaults: max 3 same-key presses per second, arrows fully disabled, mouse
-- disabled. showmode is off (options.lua) so hints render cleanly.
require("hardtime").setup({})
