require("pear").setup({
  provider = "claude",
  mode = "quiet",
  providers = {
    claude = { model = "sonnet", effort = "medium" }
  },
  keymaps = {
    enabled = true,
    peek = "<leader>op",
    apply = "<leader>oa",
    dismiss = "<leader>ox",
    sidecar = "<leader>ot",
    review = "<leader>or",
    ask = "<leader>ok",
    toggle_mode = "<leader>om",
  }
})
