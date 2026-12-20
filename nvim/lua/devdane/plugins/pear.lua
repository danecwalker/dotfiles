-- AI pair programmer (on-demand floating chat + safe diffs).
-- Note: <leader>p is system clipboard paste and <leader>a is treesitter swap,
-- so pear uses <leader>o* here to avoid keymap timeout conflicts.
require("pear").setup({
  provider = "auto", -- auto-detects claude, codex, agy, opencode, grok, copilot, gemini, ollama
  providers = {
    claude = {
      model = nil,    -- e.g. "haiku" | "sonnet" | "opus" (nil = CLI default)
      effort = "low", -- "low" | "medium" | "high" | "xhigh" | "max"
    },
    codex = {
      model = nil,    -- e.g. "o3" | "gpt-5-codex" (nil = ~/.codex/config.toml)
      effort = "low", -- "low" | "medium" | "high" | "xhigh"
    },
    agy = {
      model = nil,    -- see `agy models` (nil = agy default)
      effort = "low", -- "low" | "medium" | "high" | "xhigh" | "max"
    },
  },
  keymaps = {
    enabled = true,
    sidecar = "<leader>ok", -- toggle floating chat (focuses prompt bar)
    ask = "",
    review = "<leader>or",
    apply = "<leader>oa",
  },
})
