# VimTime

Lightweight todo and time-tracking plugin for Neovim.

## Features

- Create and manage todos
- Start/pause/resume/complete tasks with time tracking
- View daily/weekly time reports

## Installation

**Requirements:** Neovim 0.10+

Add to your `init.lua`:

```lua
require('vimtime').setup({
  storage = '~/.config/nvim/data/vimtime/data.json',
  mappings = {
    start = '<leader>tt',
    pause = '<leader>tp',
    resume = '<leader>tr',
    complete = '<leader>tc',
    list = '<leader>tl',
    delete = '<leader>td',
  },
})
```

## Usage

```vim
:VimTimeTodo Add <description>
:VimTimeStart [id]
:VimTimePause [id]
:VimTimeResume [id]
:VimTimeComplete [id]
:VimTimeList
:VimTimeDelete <id>
:VimTimeReport [daily|weekly|all]
```

## Configuration

```lua
require('vimtime').setup({
  storage = '~/.config/nvim/data/vimtime/data.json',
})
```

## License

MIT
