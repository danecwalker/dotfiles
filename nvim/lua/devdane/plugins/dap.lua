-- Debugging. nvim-dap is the client; codelldb (installed via Mason) is the
-- debug adapter that actually runs lldb against compiled C/C++ binaries.
--
-- Debug flow: set a breakpoint with <leader>db, then <F5>. You'll be prompted
-- for the executable to launch. Debug a CMake project by pointing at
-- build/<target> (build an executable target first).
local dap, dapui = require("dap"), require("dapui")

dapui.setup()

-- Open/close the UI automatically with debug sessions.
dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
dap.listeners.before.event_exited["dapui"] = function() dapui.close() end

-- codelldb adapter binary from Mason. It bundles its own lldb, so no separate
-- lldb install is needed.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = mason_bin .. "/codelldb",
    args = { "--port", "${port}" },
  },
}

-- Launch configurations; codelldb also serves rust, so include it while we're
-- here. `program` is asked for interactively on each <F5>.
for _, ft in ipairs({ "c", "cpp", "rust", "objc" }) do
  dap.configurations[ft] = {
    {
      name = "Launch executable",
      type = "codelldb",
      request = "launch",
      program = function()
        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
      end,
      cwd = "${workspaceFolder}",
      stopOnEntry = false,
    },
    {
      name = "Attach to process",
      type = "codelldb",
      request = "attach",
      pid = require("dap.utils").pick_process,
    },
  }
end

-- Keymaps.
local map = vim.keymap.set
map("n", "<F5>", dap.continue, { desc = "DAP: start/continue" })
map("n", "<F10>", dap.step_over, { desc = "DAP: step over" })
map("n", "<F11>", dap.step_into, { desc = "DAP: step into" })
map("n", "<F12>", dap.step_out, { desc = "DAP: step out" })
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP: toggle breakpoint" })
map("n", "<leader>dB", function()
  dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "DAP: conditional breakpoint" })
map("n", "<leader>dt", dap.terminate, { desc = "DAP: terminate session" })
map("n", "<leader>du", dapui.toggle, { desc = "DAP: toggle UI" })
map("n", "<leader>dr", dap.repl.open, { desc = "DAP: open REPL" })
map({ "n", "v" }, "<leader>de", dapui.eval, { desc = "DAP: eval" })
