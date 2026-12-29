# Architectural Decisions

## ADR 001: Neovim-only target

**Context**: Vim and Neovim have different APIs. Supporting both increases complexity.

**Decision**: Neovim 0.9+ only.

**Rationale**: Modern features available, Lua is native.

**Status**: Accepted

## ADR 002: Lua implementation

**Context**: Vimscript is verbose and error-prone.

**Decision**: Lua for all plugin code.

**Rationale**: Cleaner syntax, better performance, native to Neovim.

**Status**: Accepted

## ADR 003: JSON storage

**Context**: YAML requires parser, SQLite is overkill.

**Decision**: JSON file at `~/.config/nvim/data/vimtime/data.json`.

**Rationale**: Simple, human-readable, built-in JSON support in Lua.

**Status**: Accepted
