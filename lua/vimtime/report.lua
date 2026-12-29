-- Report generation

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.daily()
  local data = M.read()
  local today = vim.fn.strftime('%Y-%m-%d', {})
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      local created_date = vim.fn.strftime('%Y-%m-%d', t.created)
      if created_date == today then
        summary[t.description] = (summary[t.description] or 0) + t.time_spent
      end
    end
  end
  return 'Daily summary (' .. today .. '):\n' .. vim.fn.json.encode(summary, { indent = 2 })
end

function M.weekly()
  local data = M.read()
  local week_start = vim.fn.strftime('%Y-%m-%d', { '%Y-W%V', '%u' })
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      local created_date = vim.fn.strftime('%Y-%m-%d', t.created)
      if vim.fn.strftime('%Y-W%V', created_date) == vim.fn.strftime('%Y-W%V', {}) then
        summary[t.description] = (summary[t.description] or 0) + t.time_spent
      end
    end
  end
  return 'Weekly summary:\n' .. vim.fn.json.encode(summary, { indent = 2 })
end

function M.all()
  local data = M.read()
  local summary = {}
  for _, t in ipairs(data.todos) do
    if t.status == 'complete' then
      summary[t.description] = (summary[t.description] or 0) + t.time_spent
    end
  end
  return 'All time summary:\n' .. vim.fn.json.encode(summary, { indent = 2 })
end

function M.read()
  local ok, err = pcall(vim.fn.readfile, data_file)
  if not ok then
    return { todos = {}, sessions = {} }
  end
  local data, err = vim.fn.json.decode(table.concat(ok))
  if not data then
    return { todos = {}, sessions = {} }
  end
  return data
end

return M
