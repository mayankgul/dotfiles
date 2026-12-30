local tuna_verdicts = {
  { pattern = "accepted", icon = "", color = "green" },
  { pattern = "wrong answer", icon = "", color = "red" },
  { pattern = "time limit", icon = "󰔟", color = "red" },
  { pattern = "memory limit", icon = "󰍛", color = "red" },
  { pattern = "runtime error", icon = "", color = "red" },
  { pattern = "compilation error", icon = "", color = "orange" },
  { pattern = "failed", icon = "", color = "red" },
}

local function tuna_submission_state()
  local submit = require("tuna.problem.submit")
  local status = (submit.status() or ""):gsub("^🐟%s*", "")

  if not status or status == "" then
    return "", "", "yellow"
  end

  local normalized = status:lower()
  status = status:gsub("^%l", string.upper)

  for _, verdict in ipairs(tuna_verdicts) do
    if normalized:find(verdict.pattern, 1, true) then
      return status, verdict.icon, verdict.color
    end
  end

  return status, "󰔟", "yellow"
end

return {
  pretty_filename = function()
    if vim.g.is_cppman_active == 1 then
      return "󰘦 " .. (vim.g.page_name or "C++ Reference")
    end

    local filename = vim.fn.expand("%:t")

    if filename == "" then
      return "[No Name]"
    end

    local icon, icon_hl = require("nvim-web-devicons").get_icon(filename, vim.fn.expand("%:e"), { default = true })

    if not icon then
      icon = ""
      icon_hl = "Normal"
    end

    local modified = ""
    if vim.bo.modified then
      modified = " %#LualineModified#●%*"
    end

    local readonly = ""
    if vim.bo.readonly then
      readonly = " %#LualineReadonly#%*"
    end

    return string.format("%%#%s#%s%%* %s%s%s", icon_hl, icon, filename, modified, readonly)
  end,

  recording_macro = function()
    local reg = vim.fn.reg_recording()

    if reg == "" then
      return ""
    end

    return "󰑋 @" .. reg
  end,

  search_result = function()
    if vim.v.hlsearch == 0 then
      return ""
    end

    local ok, result = pcall(vim.fn.searchcount, {
      recompute = 0,
      maxcount = 999,
    })

    if not ok or result.total == 0 then
      return ""
    end

    return string.format(" %d/%d", result.current, result.total)
  end,

  tuna_problem = function()
    local bufnr = vim.api.nvim_get_current_buf()

    if vim.bo[bufnr].buftype ~= "" then
      return ""
    end

    local filename = vim.api.nvim_buf_get_name(bufnr)

    if filename == "" then
      return ""
    end

    local directory = vim.fs.dirname(filename)
    local basename = vim.fs.basename(filename)
    local path = vim.fs.joinpath(directory, ".tuna.json")

    if vim.fn.filereadable(path) ~= 1 then
      return ""
    end

    local ok, data = pcall(function()
      return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    end)

    if not ok or type(data) ~= "table" then
      return ""
    end

    if type(data.task) ~= "table" then
      return ""
    end

    local task = data.task[basename]

    if type(task) ~= "table" then
      return ""
    end

    if type(task.name) ~= "string" then
      return ""
    end

    local name = task.name:gsub("^%u+%d*%.%s+", "")

    return name
  end,

  tuna_submission = function()
    local status, icon = tuna_submission_state()

    if not status then
      return ""
    end

    return icon .. " " .. status
  end,

  tuna_submission_color = function()
    local colors = require("utils.colors")
    local _, _, color = tuna_submission_state()

    return {
      fg = colors[color or "yellow"],
      gui = "bold",
    }
  end,

  tuna_submission_cond = function()
    return require("tuna.problem.submit").is_submitting()
  end,
}
