return {
  "Weissle/persistent-breakpoints.nvim",
  event = "BufReadPre",
  config = function()
    local config = {
      load_breakpoints_event = { "BufReadPost" },
    }

    require("persistent-breakpoints").setup(config)
  end,
}
