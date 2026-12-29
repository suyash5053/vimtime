local ok, minitest = pcall(require, 'minitest')
if not ok then
  -- Fallback: basic test runner
  local function run_test(name, fn)
    local ok, err = pcall(fn)
    if ok then
      print('PASS: ' .. name)
    else
      print('FAIL: ' .. name .. ' - ' .. tostring(err))
    end
  end

  -- Run todo tests
  print('=== Todo Tests ===')
  run_test('todo.create', function()
    local todo = require('vimtime.todo')
    todo.setup('~/.config/nvim/data/vimtime/data.json')
    local t = todo.create('test')
    assert(t.id)
  end)

  -- Run timer tests
  print('=== Timer Tests ===')
  run_test('timer.start', function()
    local timer = require('vimtime.timer')
    timer.setup('~/.config/nvim/data/vimtime/data.json')
    timer.start('test1')
  end)

  -- Run report tests
  print('=== Report Tests ===')
  run_test('report.daily', function()
    local report = require('vimtime.report')
    report.setup('~/.config/nvim/data/vimtime/data.json')
    report.daily()
  end)

  print('Tests complete')
end
