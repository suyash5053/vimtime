local timer = require('vimtime.timer')

timer.setup('~/.config/nvim/data/vimtime/data.json')

describe('timer.start', function()
  it('starts a todo', function()
    local id = 'test123'
    local ok = timer.start(id)
    assert(ok)
  end)
end)

describe('timer.pause', function()
  it('pauses an active todo', function()
    local id = 'test123'
    timer.start(id)
    local ok = timer.pause(id)
    assert(ok)
  end)
end)

describe('timer.resume', function()
  it('resumes a paused todo', function()
    local id = 'test123'
    timer.start(id)
    timer.pause(id)
    local ok = timer.resume(id)
    assert(ok)
  end)
end)

describe('timer.complete', function()
  it('completes an active todo', function()
    local id = 'test123'
    timer.start(id)
    timer.pause(id)
    local ok = timer.complete(id)
    assert(ok)
  end)
end)
