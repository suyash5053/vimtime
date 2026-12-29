# Architecture

## Plugin Structure

```
vimtime/
├── lua/
│   └── vimtime/
│       ├── init.lua          # Main plugin, command registration
│       ├── todo.lua          # Todo CRUD operations
│       ├── timer.lua         # Time tracking logic
│       └── report.lua        # Report generation
├── data.json                 # Storage (generated)
└── docs/
    └── architecture/
        └── design.md         # This file
```

## Modules

### init.lua
- Load plugin
- Register commands (`VimTimeTodo`, `VimTimeStart`, etc.)
- Initialize lazy loading if needed

### todo.lua
- `create(desc)` → {id, description, status, created, time_spent}
- `list()` → array of todos
- `delete(id)` → boolean
- `get(id)` → todo or nil

### timer.lua
- `start(id)` → boolean
- `pause(id)` → boolean
- `resume(id)` → boolean
- `complete(id)` → boolean
- `get_duration(id)` → float (seconds)

### report.lua
- `daily()` → table of time by date
- `weekly()` → table of time by week

## Storage Format

```json
{
  "todos": [
    {
      "id": "a1b2c3d4",
      "description": "refactor auth",
      "status": "active",
      "created": 1703836800,
      "started": 1703836800,
      "paused": null,
      "completed": null,
      "time_spent": 3600.0,
      "time_entries": [
        {
          "started": 1703836800,
          "paused": null,
          "duration": 3600.0
        }
      ]
    }
  ],
  "sessions": []
}
```

## Time Tracking Model

- Work sessions are independent
- Total time = sum of completed session durations
- `started` marks when work began
- `paused` marks when work stopped (nullable)
- `completed` marks when task finished
- `time_entries` tracks each session

## Edge Cases

- **No active todo**: `start()` returns false, no error
- **Already active**: `pause()` pauses, `start()` no-op
- **Already paused**: `resume()` resumes, `pause()` no-op
- **File write fails**: Catch, show error, don't update
- **Corrupt data**: Try-catch on load, warn user, offer reset
- **Timezone**: Store UTC (Unix timestamps), display local
