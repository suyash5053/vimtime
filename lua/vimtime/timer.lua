-- Time tracking operations

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.start(id)
  local data = M.read()
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'pending' then
        t.status = 'active'
        t.started = vim.fn.strftime('%Y-%m-%d %H:%M:%S', {})
        M.write(data)
        return true
      elseif t.status == 'active' then
        return true -- already active
      end
    end
  end
  return false
end

function M.pause(id)
  local data = M.read()
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'active' then
        t.status = 'paused'
        t.paused = vim.fn.strftime('%Y-%m-%d %H:%M:%S', {})
        M.write(data)
        return true
      end
    end
  end
  return false
end

function M.resume(id)
  local data = M.read()
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'paused' then
        t.status = 'active'
        t.paused = nil
        M.write(data)
        return true
      end
    end
  end
  return false
end

function M.complete(id)
  local data = M.read()
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'active' then
        local now = vim.fn.strftime('%Y-%m-%d %H:%M:%S', {})
        t.status = 'complete'
        t.completed = now
        t.time_spent = t.time_spent + 0.0 -- placeholder, calculate properly
        table.insert(t.time_entries, {
          started = t.started,
          paused = t.paused,
          completed = now,
          duration = 0.0
        })
        M.write(data)
        return true
      end
    end
  end
  return false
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

function M.write(data)
  vim.fn.writefile(vim.fn.json.encode(data), data_file)
end

return M
