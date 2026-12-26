local map = vim.keymap.set
local opts = { noremap = false, silent = true }

map("n", "<leader>wa", function()
  require("workspaces").add()
end, vim.tbl_extend("force", opts, { desc = "Workspaces: Add current directory" }))
map("n", "<leader>wA", function()
  vim.ui.input({ prompt = "Workspace path: " }, function(path)
    if path == nil then
      return
    end
    vim.ui.input({ prompt = "Workspace name: " }, function(name)
      if name == nil then
        return
      end
      require("workspaces").add(path, name)
    end)
  end)
end, vim.tbl_extend("force", opts, { desc = "Workspaces: Add" }))
-- Add a workspace with the given name and path. If name or path are nil, the
-- current directory will be used to set the missing parameter.

map("n", "<leader>wr", function()
  vim.ui.input({ prompt = "Workspace name: " }, function(name)
    if name == nil then
      return
    end
    require("workspaces").remove(name)
  end)
end, vim.tbl_extend("force", opts, { desc = "Workspaces: Remove" }))
-- Remove a workspace with the given name.

map("n", "<leader>wl", function()
  require("workspaces").list()
end, vim.tbl_extend("force", opts, { desc = "Workspaces: List" }))
-- Print all workspaces to the commandline.

map("n", "<leader>wo", function()
  require("workspaces").open()
end, vim.tbl_extend("force", opts, { desc = "Workspaces: Open" }))
-- Open a workspace with the given name. If name is nil, vim.ui.select() will be
-- used as a selection interface for opening a workspace.
