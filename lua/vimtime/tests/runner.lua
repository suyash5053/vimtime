-- Test runner for vimtime

local data_dir = vim.fn.stdpath("data") .. "/vimtime"
vim.fn.mkdir(data_dir, "p")
local data_file = data_dir .. "/data.json"

-- Setup modules
local todo = require("todo")
local timer = require("timer")
local report = require("report")

todo.setup(data_file)
timer.setup(data_file)
report.setup(data_file)

local tests_run = 0
local tests_passed = 0
local tests_failed = 0

function run(name, fn)
	tests_run = tests_run + 1
	local ok, err = pcall(fn)
	if ok then
		tests_passed = tests_passed + 1
		print("✓ " .. name)
	else
		tests_failed = tests_failed + 1
		print("✗ " .. name .. ": " .. tostring(err))
	end
end

print("=== Phase 4: Integration Tests ===\n")

-- Cleanup function to remove all todos
local function cleanup()
	local data_file = vim.fn.stdpath("data") .. "/vimtime/data.json"
	todo.setup(data_file)
	local todos = todo.list()
	for _, t in ipairs(todos) do
		todo.delete(t.id)
	end
end

-- Todo tests
print("--- Todo Tests ---")
cleanup()
run("todo.create", function()
	local t = todo.create("test todo")
	assert(t.id, "todo.id missing")
	assert(t.description == "test todo", "description mismatch")
	assert(t.status == "pending", "status should be pending")
end)

run("todo.create unique id", function()
	local t1 = todo.create("first")
	local t2 = todo.create("second")
	assert(t1.id ~= t2.id, "ids should be unique")
end)

run("todo.list", function()
	todo.create("list test")
	local list = todo.list()
	assert(#list >= 1, "list should have items")
end)

run("todo.delete", function()
	local id = todo.create("to delete").id
	assert(todo.delete(id), "delete should return true")
	local list = todo.list()
	-- Check that the deleted todo is gone (other test todos may exist)
	local deleted_exists = false
	for _, t in ipairs(list) do
		if t.id == id then
			deleted_exists = true
			break
		end
	end
	assert(not deleted_exists, "deleted todo should not exist")
end)

-- Timer tests
print("\n--- Timer Tests ---")
cleanup()
run("timer.start", function()
	local id = todo.create("timer test").id
	assert(timer.start(id), "start should return true")
end)

run("timer.start already active", function()
	local id = todo.create("timer test 2").id
	timer.start(id)
	assert(timer.start(id), "start should return true for already active")
end)

run("timer.pause", function()
	local id = todo.create("timer test 3").id
	timer.start(id)
	assert(timer.pause(id), "pause should return true")
end)

run("timer.resume", function()
	local id = todo.create("timer test 4").id
	timer.start(id)
	timer.pause(id)
	assert(timer.resume(id), "resume should return true")
end)

run("timer.complete", function()
	local id = todo.create("timer test 5").id
	timer.start(id)
	timer.pause(id)
	timer.resume(id)
	assert(timer.complete(id), "complete should return true")
end)

run("timer.complete calculates duration", function()
	local id = todo.create("timer test 6").id
	timer.start(id)
	timer.pause(id)
	timer.resume(id)
	assert(timer.complete(id), "complete should return true")
	local t = todo.get(id)
	assert(t.time_spent >= 0, "time_spent should be >= 0")
	assert(#t.time_entries == 1, "should have one time entry")
end)

-- Report tests
print("\n--- Report Tests ---")
cleanup()
run("report.daily", function()
	local summary = report.daily()
	assert(summary, "daily should return summary")
end)

run("report.weekly", function()
	local summary = report.weekly()
	assert(summary, "weekly should return summary")
end)

run("report.all", function()
	local summary = report.all()
	assert(summary, "all should return summary")
end)

-- Edge cases
print("\n--- Edge Cases ---")
run("start without todo", function()
	local ok = timer.start("nonexistent")
	assert(not ok, "should return false for nonexistent todo")
end)

run("delete nonexistent", function()
	local ok = todo.delete("nonexistent-id")
	assert(not ok, "should return false for nonexistent todo")
end)

print("\n=== Summary ===")
print("Tests run: " .. tests_run)
print("Passed: " .. tests_passed)
print("Failed: " .. tests_failed)
return tests_failed == 0
