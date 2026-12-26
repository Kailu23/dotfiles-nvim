return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = function(_, opts)
    return vim.tbl_deep_extend("force", opts, require "configs.snacks-nvim")
  end,
}
