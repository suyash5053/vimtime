-- Report generation

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.daily()
  local data = M.read()
  local today = vim.fn.strftime('%Y-%m-%d', vim.uv.now())
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      local created_date = vim.fn.strftime('%Y-%m-%d', t.created)
      if created_date == today then
        summary[t.description] = (summary[t.description] or 0) + t.time_spent
      end
    end
  end
  return 'Daily summary (' .. today .. '):\n' .. vim.json.encode(summary, { indent = 2 })
end

function M.weekly()
  local data = M.read()
  local today = vim.uv.now()
  local today_week = vim.fn.strftime('%Y-W%V', today)
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      local created_date = vim.fn.strftime('%Y-%m-%d', t.created)
      if vim.fn.strftime('%Y-W%V', created_date) == today_week then
        summary[t.description] = (summary[t.description] or 0) + t.time_spent
      end
    end
  end
  return 'Weekly summary:\n' .. vim.json.encode(summary, { indent = 2 })
end

function M.all()
  local data = M.read()
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      summary[t.description] = (summary[t.description] or 0) + t.time_spent
    end
  end
  return 'All time summary:\n' .. vim.json.encode(summary, { indent = 2 })
end

function M.read()
  local content = vim.fn.readfile(data_file, "json")
  if not content then
    return { todos = {}, sessions = {} }
  end
  local data = vim.json.decode(table.concat(content))
  if not data then
    return { todos = {}, sessions = {} }
  end
  return data
end

return M
