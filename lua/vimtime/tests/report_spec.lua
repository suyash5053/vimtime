local report = require('vimtime.report')

report.setup('~/.config/nvim/data/vimtime/data.json')

describe('report.daily', function()
  it('returns daily summary', function()
    local summary = report.daily()
    assert(summary)
  end)
end)

describe('report.weekly', function()
  it('returns weekly summary', function()
    local summary = report.weekly()
    assert(summary)
  end)
end)

describe('report.all', function()
  it('returns all time summary', function()
    local summary = report.all()
    assert(summary)
  end)
end)
