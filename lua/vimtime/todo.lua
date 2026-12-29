-- Todo CRUD operations

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.create(desc)
  local data = M.read()
  local now_unix = vim.uv.now()
  local now = vim.fn.strftime('%Y-%m-%d %H:%M:%S', now_unix)
  local todo = {
    id = vim.fn.strftime('%Y%m%d%H%M%S', now_unix) .. math.random(1000, 9999),
    description = desc,
    status = 'pending',
    created = now,
    started = nil,
    paused = nil,
    completed = nil,
    time_spent = 0.0,
    time_entries = {}
  }
  table.insert(data.todos, todo)
  M.write(data)
  return todo
end

function M.list()
  local data = M.read()
  return data.todos or {}
end

function M.delete(id)
  local data = M.read()
  for i, t in ipairs(data.todos) do
    if t.id == id then
      table.remove(data.todos, i)
      M.write(data)
      return true
    end
  end
  return false
end

function M.get(id)
  local data = M.read()
  for _, t in ipairs(data.todos) do
    if t.id == id then
      return t
    end
  end
  return nil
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

function M.write(data)
  vim.fn.writefile({ vim.json.encode(data) }, data_file)
end

return M
