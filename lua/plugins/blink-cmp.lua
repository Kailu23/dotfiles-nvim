return {
  "saghen/blink.cmp",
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
  opts = require "configs.blink-cmp",
  opts_extend = { "sources.default" },
}
