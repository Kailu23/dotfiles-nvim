local dap = require "dap"
local helpers = require "configs.helpers.dap"
local system = vim.loop.os_uname().sysname
local netcoredbg_path = ""
local codelldb_path = ""

if system == "Windows_NT" then
  netcoredbg_path = vim.fn.stdpath "data" .. "/mason/packages/netcoredbg/netcoredbg/netcoredbg.exe"
  codelldb_path = vim.fn.stdpath "data" .. "/mason/bin/codelldb.exe"
elseif system == "Linux" then
  netcoredbg_path = vim.fn.stdpath "data" .. "/mason/packages/netcoredbg/netcoredbg"
  codelldb_path = vim.fn.stdpath "data" .. "/mason/bin/codelldb"
end

local netcoredbg_adapter = {
  type = "executable",
  command = netcoredbg_path,
  args = { "--interpreter=vscode" },
  options = {
    detached = true,
  },
}
local codelldb_adapter = {
  type = "executable",
  command = codelldb_path,
}

if system == "Windows_NT" then
  codelldb_adapter.detached = false
end

dap.set_log_level "TRACE"
dap.adapters.netcoredbg = netcoredbg_adapter -- needed for normal debugging
dap.adapters.coreclr = netcoredbg_adapter -- needed for unit test debugging
dap.adapters.codelldb = codelldb_adapter

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "launch - netcoredbg",
    request = "launch",
    program = function()
      return require("dap-dll-autopicker").build_dll_path()
    end,
    console = "integratedTerminal",
    runInTerminal = true,
  },
}

local codelldb_launch = {
  name = "Build and debug - codelldb",
  type = "codelldb",
  request = "launch",
  program = helpers.buildAndPick,
  cwd = "${workspaceFolder}",
  stopOnEntry = false,
  terminal = "integrated",
}

dap.configurations.c = { codelldb_launch }
dap.configurations.cpp = { codelldb_launch }
dap.configurations.rust = {
  vim.tbl_extend("force", codelldb_launch, {
    sourceLanguages = { "rust" },
    initCommands = {
      "settings set stop-disassembly-display never",
    },
  }),
}
