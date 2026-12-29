-- Time tracking operations

local M = {}

local data_file = nil

function M.setup(storage_path)
  data_file = storage_path
end

function M.start(id)
  local data = M.read()
  local now_unix = vim.uv.now()
  local now = vim.fn.strftime('%Y-%m-%d %H:%M:%S', now_unix)
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'pending' then
        t.status = 'active'
        t.started = now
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
  local now_unix = vim.uv.now()
  local now = vim.fn.strftime('%Y-%m-%d %H:%M:%S', now_unix)
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'active' then
        t.status = 'paused'
        t.paused = now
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
  local now_unix = vim.uv.now()
  local now = vim.fn.strftime('%Y-%m-%d %H:%M:%S', now_unix)
  for i, t in ipairs(data.todos) do
    if t.id == id then
      if t.status == 'active' then
        t.status = 'complete'
        t.completed = now
        -- Parse full timestamp strings (started and now use same format)
        local started = t.started
        local completed = now
        -- Convert to seconds since epoch using date parsing
        local function parse_timestamp(ts)
          local year, month, day, hour, min, sec = string.match(ts, '(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)')
          return os.time { year = tonumber(year), month = tonumber(month), day = tonumber(day), hour = tonumber(hour), min = tonumber(min), sec = tonumber(sec) }
        end
        local started_sec = parse_timestamp(started)
        local completed_sec = parse_timestamp(completed)
        t.time_spent = (completed_sec - started_sec)
        table.insert(t.time_entries, {
          started = t.started,
          paused = t.paused,
          completed = now,
          duration = t.time_spent
        })
        M.write(data)
        return true
      end
    end
  end
  return false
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
