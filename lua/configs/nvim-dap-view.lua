local highlight = vim.api.nvim_set_hl

highlight(0, "DapBreakpoint", { fg = "#FF0000" })
highlight(0, "DapStopped", { bg = "#3b3d0e", fg = "" })
-- https://emojipedia.org/en/stickers/search?q=circle
vim.fn.sign_define("DapBreakpoint", {
  text = "🔴",
  texthl = "DapBreakpoint",
})

vim.fn.sign_define("DapBreakpointCondition", {
  text = "🟥",
  texthl = "DapBreakpoint",
})

vim.fn.sign_define("DapStopped", {
  text = "🔴",
  texthl = "DapBreakpoint",
  linehl = "DapStopped",
  numhl = "DapStopped",
})
vim.fn.sign_define("DapBreakpointRejected", {
  text = "⭕",
  texthl = "DapBreakpoint",
  linehl = "DapStopped",
  numhl = "DapStopped",
})

local function set_dap_view_highlights()
  local c = {
    bg = "#171928",
    surface = "#292D48",
    fg = "#EBFAFA",
    muted = "#4D5588",
    border = "#3B4261",
    purple = "#A48CF2",
  }

  -- Inactive sections
  highlight(0, "NvimDapViewTab", {
    fg = c.muted,
    bg = c.bg,
  })

  -- Active section
  highlight(0, "NvimDapViewTabSelected", {
    fg = c.fg,
    bg = c.surface,
    bold = true,
  })

  -- Inactive separators
  highlight(0, "NvimDapViewTabSeparator", {
    fg = c.border,
    bg = c.bg,
  })

  -- Active separators
  highlight(0, "NvimDapViewTabSelectedSeparator", {
    fg = c.purple,
    bg = c.surface,
  })

  -- Remaining winbar background
  highlight(0, "NvimDapViewTabFill", {
    bg = c.bg,
  })
end

set_dap_view_highlights()

local config = {
  winbar = {
    sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "console" },
    default_section = "scopes",
  },
  auto_toggle = true,
}

return config
