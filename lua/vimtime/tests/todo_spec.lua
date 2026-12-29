local todo = require('vimtime.todo')

-- Setup
todo.setup('~/.config/nvim/data/vimtime/data.json')

describe('todo.create', function()
  it('creates a todo with unique id', function()
    local t = todo.create('test todo')
    assert(t.id)
    assert(t.description == 'test todo')
    assert(t.status == 'pending')
  end)
end)

describe('todo.list', function()
  it('returns all todos', function()
    todo.create('todo 1')
    todo.create('todo 2')
    local list = todo.list()
    assert(#list == 2)
  end)
end)

describe('todo.delete', function()
  it('deletes a todo', function()
    local id = todo.create('to delete')[1].id
    assert(todo.delete(id))
    local list = todo.list()
    assert(#list == 0)
  end)
end)
