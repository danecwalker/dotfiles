-- pcall: typst-preview's setup downloads its binaries on first use and throws
-- if that fails — don't let that abort the rest of the config (LSP, …).
pcall(require("typst-preview").setup)
