# VimTime: Todo and Time-Tracking Plugin for Neovim

## Project State

- **Phase**: Phase 3 (Architecture)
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
- Storage: YAML or JSON (see docs)
- Time tracking: session-based (start/end timestamps)

## Documentation

- `README.md`: User-facing
- `CLAUDE.md`: Dev instructions (this file)
- `docs/`: Product, architecture, decisions
- `docs/handoffs/current-state.md`: Session continuity

## Current Files

- `autoload/vimtime.py`: Legacy Python API (reference only)
- `docs/implementation/progress.md`: Progress tracker
