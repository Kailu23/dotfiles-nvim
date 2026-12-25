return {
  "saghen/blink.cmp",
  version = false,
  event = "BufEnter",
  dependencies = {
    "saghen/blink.lib",
    "rafamadriz/friendly-snippets",
  },
  build = function()
    require("blink.cmp").build():pwait()
  end,

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = function(_, opts)
    return vim.tbl_deep_extend("force", opts, require "configs.blink-cmp")
  end,
  opts_extend = { "sources.default" },
}
