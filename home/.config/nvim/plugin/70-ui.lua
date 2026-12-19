local add = vim.pack.add
local now, later = Config.now, Config.later

-- TODO need to figure out how to make more use of this.
-- also has the nvim team made this better
later(function()
	add({ "https://github.com/stevearc/quicker.nvim" })
	local quicker = require("quicker")
	quicker.setup({
		keys = {
			{
				">",
				function()
					quicker.expand({ before = 2, after = 2, add_to_existing = true })
				end,
				desc = "Expand quickfix context",
			},
			{
				"<",
				function()
					quicker.collapse()
				end,
				desc = "Collapse quickfix context",
			},
		},
	})
end)

now(function()
	local icons = require("mini.icons")
	icons.setup()

	icons.mock_nvim_web_devicons()
	later(MiniIcons.tweak_lsp_kind)
end)

later(function()
	require("mini.hipatterns").setup({
		highlighters = {
			fixme = { pattern = "FIXME", group = "MiniHipatternsFixme" },
			hack = { pattern = "HACK", group = "MiniHipatternsHack" },
			todo = { pattern = "TODO", group = "MiniHipatternsTodo" },
			note = { pattern = "NOTE", group = "MiniHipatternsNote" },
			agent = { pattern = "@agent", group = "DiagnosticError" },
		},
	})
end)

later(function()
	require("mini.animate").setup()
	require("mini.cursorword").setup()
	require("mini.cmdline").setup()
	require("mini.input").setup()
end)

now(function()
	require("mini.tabline").setup()
	require("mini.statusline").setup()
	-- 0.19: statuscolumn with wrapped/virtual-line marks and dimmed inactive windows.
	require("mini.statuscolumn").setup()
end)

local filterout_lua_diagnosing = function(notif_arr)
	local not_diagnosing = function(notif)
		return not vim.startswith(notif.msg, "lua_ls: Diagnosing")
	end
	notif_arr = vim.tbl_filter(not_diagnosing, notif_arr)
	return MiniNotify.default_sort(notif_arr)
end

now(function()
	local notify = require("mini.notify")

	notify.setup({
		content = { sort = filterout_lua_diagnosing },
		window = { config = { border = "rounded" } },
	})

	vim.notify = notify.make_notify()

	table.insert(Config.leader_group_clues, { mode = "n", keys = "<Leader>n", desc = "+Notifications" })

	local sorted_notifications = function()
		local notifications = MiniNotify.get_all()
		table.sort(notifications, function(a, b)
			return a.ts_update < b.ts_update
		end)
		return notifications
	end

	local formatted_notifications = function(notifications)
		return vim.tbl_map(MiniNotify.default_format, notifications)
	end

	vim.keymap.set("n", "<Leader>nh", MiniNotify.show_history, { desc = "Notification history" })
	vim.keymap.set("n", "<Leader>ny", function()
		local notifications = sorted_notifications()
		local latest = notifications[#notifications]
		if latest == nil then
			return vim.notify("No notifications to copy", vim.log.levels.WARN)
		end
		vim.fn.setreg("+", MiniNotify.default_format(latest))
		vim.notify("Copied latest notification")
	end, { desc = "Copy latest notification" })
	vim.keymap.set("n", "<Leader>nY", function()
		local lines = formatted_notifications(sorted_notifications())
		if #lines == 0 then
			return vim.notify("No notifications to copy", vim.log.levels.WARN)
		end
		vim.fn.setreg("+", table.concat(lines, "\n"))
		vim.notify("Copied notification history")
	end, { desc = "Copy notification history" })
end)

later(function()
	local clue = require("mini.clue")

	clue.setup({
		triggers = { -- Leader triggers
			{ mode = "n", keys = "<Leader>" },
			{ mode = "x", keys = "<Leader>" }, -- Built-in completion
			{ mode = "n", keys = [[\]] }, -- mini.basics
			{ mode = "n", keys = "[" }, -- mini.bracketed
			{ mode = "n", keys = "]" },
			{ mode = "x", keys = "[" },
			{ mode = "x", keys = "]" },
			{ mode = "i", keys = "<C-x>" },
			{ mode = "n", keys = "g" }, -- `g` key
			{ mode = "x", keys = "g" },
			{ mode = "n", keys = "m" }, -- Marks
			{ mode = "x", keys = "'" },
			{ mode = "x", keys = "`" },
			{ mode = "n", keys = '"' }, -- Registers
			{ mode = "x", keys = '"' },
			{ mode = "i", keys = "<C-r>" },
			{ mode = "c", keys = "<C-r>" },
			{ mode = "n", keys = "<C-w>" }, -- Window commands
			{ mode = "n", keys = "z" }, -- `z` key
			{ mode = "x", keys = "z" },
		},
		window = {
			delay = 0,
			config = { width = "auto" },
		},

		clues = {
			Config.leader_group_clues,
			clue.gen_clues.builtin_completion(),
			clue.gen_clues.g(),
			clue.gen_clues.marks(),
			clue.gen_clues.registers(),
			clue.gen_clues.windows(),
			clue.gen_clues.z(),
		},
	})
end)
