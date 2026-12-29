-- Todo CRUD operations

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.create(desc)
  local data = M.read()
  local todo = {
    id = vim.fn.strftime('%Y%m%d%H%M%S', vim.fn.strftime('%Y-%m-%d %H:%M:%S', {})) .. vim.fn.random(),
    description = desc,
    status = 'pending',
    created = vim.fn.strftime('%Y-%m-%d %H:%M:%S', {}),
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
