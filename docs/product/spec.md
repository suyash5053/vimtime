# VimTime Product Specification

## Problem Statement

Developers lose track of time spent on tasks while coding. Existing todo managers don't track time. Vim/Neovim users want editor-native time tracking without leaving the editor.

## Target Users

- Vim/Neovim power users
- Developers who manage tasks in their editor
- People who want to understand time allocation

## Core Features

1. **Todo management**
   - Create todo with description
   - List todos with status
   - Delete todo

2. **Time tracking**
   - Start timer on active todo
   - Pause/resume timer
   - Complete todo, record final time

3. **Reports**
   - Daily time summary
   - Weekly time summary

## Non-Goals

- File browsing
- Task assignment
- Comments/notes on tasks
- Integration with external services
- GUI

## Main User Workflows

1. Create todo: `:VimTimeTodo Add refactor auth`
2. Start: `:VimTimeStart`
3. Pause: `:VimTimePause`
4. Complete: `:VimTimeComplete`
5. List: `:VimTimeList`
6. Delete: `:VimTimeDelete <id>`

## Functional Requirements

- Create todo with unique ID
- Start timer sets `started` timestamp
- Pause sets `paused` timestamp
- Resume clears `paused`
- Complete calculates duration, sets `completed`
- List shows id, description, status, total time
- Delete removes todo
- Store data in `~/.config/vimtime/data.json`

## Non-Functional Requirements

- < 50KB data file
- < 100ms command response
- No external dependencies
- Handle file write errors gracefully
- Validate timestamps on load

## MVP Scope

- Basic todo CRUD
- Start/pause/resume/complete
- List todos
- Simple reports (text output)

## Acceptance Criteria

- Create todo → appears in list
- Start → timer begins
- Pause → timer stops
- Resume → timer continues
- Complete → duration recorded
- Delete → todo removed
- Data persists across restarts
