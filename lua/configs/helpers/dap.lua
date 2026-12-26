local M = {}

local function readJSON(path)
  return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
end

local function cmakeExecutables(build)
  local reply = build .. "/.cmake/api/v1/reply/"
  local indexes = vim.fn.glob(reply .. "index-*.json", false, true)
  if #indexes == 0 then
    return {}
  end
  local model = readJSON(reply .. readJSON(indexes[#indexes]).reply["codemodel-v2"].jsonFile)
  local found = {}
  for _, ref in ipairs(model.configurations[1].targets) do
    local target = readJSON(reply .. ref.jsonFile)
    if target.type == "EXECUTABLE" then
      local path = target.artifacts[1].path
      if path:sub(1, 1) ~= "/" then
        path = build .. "/" .. path
      end
      table.insert(found, path)
    end
  end
  return found
end

local function cmake_query(prg)
  if prg:find "^cmake" then
    local query = vim.fn.getcwd() .. "/build/.cmake/api/v1/query"
    vim.fn.mkdir(query, "p")
    vim.fn.writefile({}, query .. "/codemodel-v2")
  end
end

local function guessProgram(prg)
  if prg:find "^cargo" then
    local root = vim.fs.root(0, "Cargo.toml")
    if not root then
      return nil
    end
    local res = vim
      .system({ "cargo", "metadata", "--no-deps", "--format-version", "1" }, { cwd = root, text = true })
      :wait()
    if res.code ~= 0 then
      return nil
    end
    local meta = vim.json.decode(res.stdout)
    local bins = {}
    for _, package in ipairs(meta.packages) do
      if package.manifest_path == root .. "/Cargo.toml" then
        for _, target in ipairs(package.targets) do
          if vim.tbl_contains(target.kind, "bin") then
            table.insert(bins, meta.target_directory .. "/debug/" .. target.name)
          end
        end
      end
    end
    return #bins == 1 and bins[1] or nil
  end

  if prg:find "^cmake" then
    local found = cmakeExecutables(vim.fn.getcwd() .. "/build")
    return #found == 1 and found[1] or nil
  end

  local single = vim.fn.expand "%:p:r"
  return vim.fn.executable(single) == 1 and single or nil
end

function M.buildAndPick()
  local dap = require "dap"
  local prg = vim.bo.makeprg ~= "" and vim.bo.makeprg or vim.o.makeprg

  prg = vim.fn.expandcmd((prg:gsub("%$%*", "")))
  cmake_query(prg)
  local res = vim.system({ "sh", "-c", prg }, { text = true }):wait()
  if res.code ~= 0 then
    local lines = vim.split((res.stdout or "") .. (res.stderr or ""), "\n")
    vim.fn.setqflist({}, " ", { title = prg, lines = lines })
    vim.cmd "copen"
    return dap.ABORT
  end

  local path = guessProgram(prg)
  if path then
    return path
  end

  return coroutine.create(function(DapCo)
    vim.ui.input({ prompt = "Executable: ", default = vim.fn.getcwd() .. "/", completion = "file" }, function(input)
      coroutine.resume(DapCo, (input and input ~= "") and input or dap.ABORT)
    end)
  end)
end

return M
