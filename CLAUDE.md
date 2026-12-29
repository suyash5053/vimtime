# VimTime: Todo and Time-Tracking Plugin for Neovim

## Project State

- **Phase**: Phase 5 (Code Review & Polish)
- **Target**: Neovim 0.9+
- **Language**: Lua
- **Storage**: `~/.config/vimtime/data.json` (JSON)

## Core Features

- Create/manage todos
- Start/pause/resume/complete tasks
- Track time per task
- Daily/weekly reports

## Architecture

- Plugin entry: `lua/vimtime/init.lua`
- Command registration via `vim.api.nvim_create_user_command`
- Storage: JSON file storage
- Time tracking: session-based (start/end timestamps)

## Documentation

- `README.md`: User-facing
- `CLAUDE.md`: Dev instructions (this file)
- `docs/`: Product, architecture, decisions
- `docs/handoffs/current-state.md`: Session continuity

## Current Files

- `autoload/vimtime.py`: Legacy Python API (reference only)
- `docs/implementation/progress.md`: Progress tracker

## Critical API Usage

### NEVER use these (deprecated/invalid):
- `vim.fn.now()` → Use `vim.uv.now()`
- `vim.fn.random()` → Use `math.random()`
- `vim.fn.json.encode()` → Use `vim.json.encode()`
- `vim.fn.json.decode()` → Use `vim.json.decode()`

### ALWAYS use these:
- `vim.uv.now()` - Get Unix timestamp in milliseconds
- `math.random(min, max)` - Generate random number
- `vim.json.encode(data)` - Encode to JSON string
- `vim.json.decode(str)` - Decode JSON string
- `vim.fn.writefile({json_string}, path)` - Write file (wrap in array)

## Test Runner Rules

1. Run from `lua/vimtime` directory
2. Use relative requires: `require("todo")`, `require("timer")`, `require("report")`
3. Data dir: `vim.fn.stdpath("data") .. "/vimtime"`
4. Read bash output BEFORE responding
5. Use `test-engineer` skill for test analysis

## Critical API Usage

### NEVER use these (deprecated/invalid):
- `vim.fn.now()` → Use `vim.uv.now()`
- `vim.fn.random()` → Use `math.random()`
- `vim.fn.json.encode()` → Use `vim.json.encode()`
- `vim.fn.json.decode()` → Use `vim.json.decode()`

### ALWAYS use these:
- `vim.uv.now()` - Get Unix timestamp in milliseconds
- `math.random(min, max)` - Generate random number
- `vim.json.encode(data)` - Encode to JSON string
- `vim.json.decode(str)` - Decode JSON string
- `vim.fn.writefile({json_string}, path)` - Write file (wrap in array)

## Test Runner Rules

1. Run from `lua/vimtime` directory
2. Use relative requires: `require("todo")`, `require("timer")`, `require("report")`
3. Data dir: `vim.fn.stdpath("data") .. "/vimtime"`
4. Read bash output BEFORE responding
5. Use `test-engineer` skill for test analysis

## Anti-Patterns to Avoid

1. **Don't skip reading bash output** - Always read task output files before responding
2. **Don't use vim.fn.json.* ** - Use vim.json.* directly
3. **Don't repeat the same fix** - Read output, analyze, fix once
4. **Don't run tests without reading errors** - Read output file first
5. **Don't assume tests pass** - Always verify test results from bash output
6. **Don't expect list to be empty after delete** - Tests may have leftover todos from previous tests; check that deleted item is gone, not that list is empty

## Lessons Learned

- Tests run in same process - artifacts persist between tests
- Always add cleanup() between test groups
- Fix tests, don't delete them
- Read test output before making changes
