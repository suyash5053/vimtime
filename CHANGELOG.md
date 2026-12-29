# Changelog

## [0.1.0] - 2026-12-30

### Added
- Todo creation and management
- Time tracking (start/pause/resume/complete)
- Daily/weekly reports
- Integration test suite (15 tests)

### Changed
- Fixed timestamp calculation to parse full Unix timestamps
- Fixed test cleanup to run between test groups
- Fixed todo.delete to verify deletion (not empty list)
- Fixed module requires to use qualified paths

### Fixed
- Deprecated API usage (vim.fn.now → vim.uv.now, vim.fn.json → vim.json)
- Timestamp parsing in timer.complete (capture groups for date components)
- Test edge cases (nonexistent todo, nonexistent id deletion)
