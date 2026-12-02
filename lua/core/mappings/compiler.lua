local map = vim.keymap.set
local opts = { noremap = true, silent = true }

map("n", "<leader>b", "<CMD>make<CR>", vim.tbl_extend("force", opts, { desc = "Build" }))
map("n", "<leader>cd", "<CMD>compiler dotnet<CR>", vim.tbl_extend("force", opts, { desc = "Set dotnet compiler" }))
map(
  "n",
  "<leader>cr",
  function()
    vim.cmd [[setlocal makeprg=rustc\ -g\ -C\ opt-level=0\ %:S]]
  end,
  vim.tbl_extend("force", opts, {
    desc = "Set rustc compiler",
  })
)
