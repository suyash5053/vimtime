-- VimTime: Todo and time-tracking plugin for Neovim
-- https://github.com/suyash5053/vimtime

local M = {}

-- Storage path
local DATA_FILE = vim.fn.stdpath("data") .. "/vimtime/data.json"

-- Load modules
local todo = require("vimtime.todo")
local timer = require("vimtime.timer")
local report = require("vimtime.report")

-- Register commands
function M.setup(opts)
	opts = opts or {}
	opts.storage = opts.storage or DATA_FILE

	-- :VimTimeTodo
	vim.api.nvim_create_user_command("VimTimeTodo", function(args)
		local parts = vim.split(args:match("%s*(.*)"), "%s+", { trimempty = true })
		if #parts < 1 then
			vim.notify("Usage: :VimTimeTodo Add <description>", vim.log.levels.WARN)
			return
		end

		local action = parts[1]
		local desc = table.concat(parts, " ")

		if action == "Add" then
			local todo = todo.create(desc)
			vim.notify("Created todo: " .. desc .. " (id: " .. todo.id .. ")", vim.log.levels.INFO)
			return todo.id
		elseif action == "List" then
			local list = todo.list()
			for _, t in ipairs(list) do
				vim.fn.echo(
					t.id
						.. "  ["
						.. t.status
						.. "]  "
						.. t.description
						.. "  "
						.. string.format("%.1f", t.time_spent)
						.. "s"
				)
			end
		elseif action == "Delete" then
			local id = args:match("%s*(.-)%s*(Add|List|Delete)$")
			if id then
				todo.delete(id)
				vim.notify("Deleted todo: " .. id, vim.log.levels.INFO)
			end
		end
	end, { nargs = 1, range = false })

	-- :VimTimeStart
	vim.api.nvim_create_user_command("VimTimeStart", function(args)
		local id = args
		if id == "<buffer>" then
			id = vim.api.nvim_get_current_buf()
		end
		if timer.start(id) then
			vim.notify("Started timer on todo: " .. id, vim.log.levels.INFO)
		else
			vim.notify("No active todo to start", vim.log.levels.WARN)
		end
	end, { nargs = 1, range = false })

	-- :VimTimePause
	vim.api.nvim_create_user_command("VimTimePause", function(args)
		local id = args or "<buffer>"
		if id == "<buffer>" then
			id = vim.api.nvim_get_current_buf()
		end
		timer.pause(id)
		vim.notify("Paused timer", vim.log.levels.INFO)
	end, { nargs = 1, range = false })

	-- :VimTimeResume
	vim.api.nvim_create_user_command("VimTimeResume", function(args)
		local id = args or "<buffer>"
		if id == "<buffer>" then
			id = vim.api.nvim_get_current_buf()
		end
		timer.resume(id)
		vim.notify("Resumed timer", vim.log.levels.INFO)
	end, { nargs = 1, range = false })

	-- :VimTimeComplete
	vim.api.nvim_create_user_command("VimTimeComplete", function(args)
		local id = args or "<buffer>"
		if id == "<buffer>" then
			id = vim.api.nvim_get_current_buf()
		end
		timer.complete(id)
		vim.notify("Completed todo: " .. id, vim.log.levels.INFO)
	end, { nargs = 1, range = false })

	-- :VimTimeReport
	vim.api.nvim_create_user_command("VimTimeReport", function(args)
		local mode = args or "daily"
		if mode == "daily" then
			print(report.daily())
		elseif mode == "weekly" then
			print(report.weekly())
		else
			print(report.all())
		end
	end, { nargs = 1, range = false })

	-- Save storage path for modules
	M.storage = opts.storage
end

return M
