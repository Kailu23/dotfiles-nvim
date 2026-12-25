local map = vim.keymap.set
local opts = { noremap = true, silent = true }
local dap = require("dap")
local persistentBreakpoints = require("persistent-breakpoints.api")
local dapView = require("dap-view")

map("n", "<F5>", function()
  dap.continue()
end, vim.tbl_extend("force", opts, { desc = "DAP: Continue/Start" }))
map("n", "<S-F5>", function()
  dap.terminate { { restart = false } }
end, vim.tbl_extend("force", opts, { desc = "DAP: Terminate" }))
map("n", "<C-S-F5>", function()
  dap.restart()
end, vim.tbl_extend("force", opts, { desc = "DAP: Restart" }))
map("n", "<F6>", function()
  dap.pause()
end, vim.tbl_extend("force", opts, { desc = "DAP: Pause" }))
-- map("n", "<F6>", "<Cmd>lua require('neotest').run.run({strategy = 'dap'})<CR>", vim.tbl_extend("force", opts, { desc = ""}))
map("n", "<F9>", function()
  persistentBreakpoints.toggle_breakpoint()
end, vim.tbl_extend("force", opts, { desc = "DAP: Toggle breakpoint" }))
map("n", "<C-F9>", function()
  persistentBreakpoints.set_conditional_breakpoint()
end, vim.tbl_extend("force", opts, { desc = "DAP: Toggle conditional breakpoint" }))
map("n", "<C-S-A-F9>", function()
  persistentBreakpoints.clear_all_breakpoints()
end, vim.tbl_extend("force", opts, { desc = "DAP: Clear all breakpoints" }))
map("n", "<F10>", function()
  dap.step_over()
end, vim.tbl_extend("force", opts, { desc = "DAP: Step over" }))
map("n", "<F11>", function()
  dap.step_into()
end, vim.tbl_extend("force", opts, { desc = "DAP: Step into" }))
map("n", "<S-F11>", function()
  dap.step_out()
end, vim.tbl_extend("force", opts, { desc = "DAP: Step out" }))
-- map("n", "<F12>", "<Cmd>lua require'dap'.step_out()<CR>", vim.tbl_extend("force"DAP: ""}))
map(
  "n",
  "<leader>dr",
  "<Cmd>lua require'dap'.repl.toggle()<CR>",
  vim.tbl_extend("force", opts, { desc = "DAP: Toggle REPL" })
)
map(
  "n",
  "<leader>dl",
  "<Cmd>lua require'dap'.run_last()<CR>",
  vim.tbl_extend("force", opts, { desc = "DAP: Run last" })
)
map(
  "n",
  "<leader>dt",
  "<Cmd>lua require('neotest').run.run({strategy = 'dap'})<CR>",
  vim.tbl_extend("force", opts, { desc = "DAP: Run nearest test" })
)

-- map("n", "<leader>de", function ()
-- local dap = require("dap")
--   local var = vim.fn.expand("<cword>")
--   dap.set_variable(var)
--
-- end, vim.tbl_extend("force", opts, { desc = "DAP: Edit variable under cursor"}))

-- DAP UI mappings

map("n", "<leader>du", function()
  dapView.toggle()
end, vim.tbl_extend("force", opts, { desc = "DAP: Toggle UI" }))

map({ "n", "v" }, "<leader>dw", function()
  dapView.add_expr()
end, vim.tbl_extend("force", opts, { desc = "DAP: Add word under cursor to Watches" }))

map({"n", "v"}, "<leader>dh", function()
    dapView.hover()
end, vim.tbl_deep_extend("force", opts, { desc = "DAP: Hover"}))
