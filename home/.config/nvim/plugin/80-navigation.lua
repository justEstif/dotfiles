local now, later = Config.now, Config.later local add = vim.pack.add

-- Picker keymaps (mini.pick, configured below). ui_select routes through
-- mini.pick via pick.ui_select.
later(function()
	local choose_all = function()
		local mappings = MiniPick.get_picker_opts().mappings
		vim.api.nvim_input(mappings.mark_all .. mappings.choose_marked)
	end

  -- TODO always feel like i don't have the full mini.nvim features understood
  -- might need to go through the docs and get this figured out
	local pick = require("mini.pick")

	pick.setup({
		mappings = {
			choose_all = { char = "<C-q>", func = choose_all },
		},
	})

	vim.ui.select = pick.ui_select
	vim.keymap.set("n", [[g/]], "<Cmd>Pick grep_live<cr>", {
		desc = "live grep",
	})
	vim.keymap.set("n", "<C-p>", "<Cmd>Pick files<CR>", {
		desc = "files",
	})
	vim.keymap.set("n", "gb", "<Cmd>Pick buffers<CR>", {
		desc = "buffers",
	})
end)

now(function()
	local files = require("mini.files")
	files.setup({
		options = {
		  use_as_default_explorer = true,
		  permanent_delete = false
		},
		mappings = {
			go_in = "L",
			go_in_plus = "l",
			go_out = "H",
			go_out_plus = "h",
		},
	})

	local map_split = function(buf_id, lhs, direction, close_on_file)
		local rhs = function()
			local new_target_window
			local cur_target_window = files.get_explorer_state().target_window
			if cur_target_window ~= nil then
				vim.api.nvim_win_call(cur_target_window, function()
					vim.cmd("belowright " .. direction .. " split")
					new_target_window = vim.api.nvim_get_current_win()
				end)

				files.set_target_window(new_target_window)
				files.go_in({ close_on_file = close_on_file })
			end
		end

		local desc = "Open in " .. direction .. " split"
		if close_on_file then
			desc = desc .. " and close"
		end
		vim.keymap.set("n", lhs, rhs, { buffer = buf_id, desc = desc })
	end

	vim.api.nvim_create_autocmd("User", {
		pattern = "MiniFilesBufferCreate",
		callback = function(args)
			local buf_id = args.data.buf_id
			map_split(buf_id, "<C-s>", "horizontal", false)
		end,
	})

	local show_dotfiles = true

	local filter_show = function(fs_entry)
		return true
	end

	local filter_hide = function(fs_entry)
		return not vim.startswith(fs_entry.name, ".")
	end

	local toggle_dotfiles = function()
		show_dotfiles = not show_dotfiles
		local new_filter = show_dotfiles and filter_show or filter_hide
		files.refresh({ content = { filter = new_filter } })
	end

	vim.api.nvim_create_autocmd("User", {
		pattern = "MiniFilesBufferCreate",
		callback = function(args)
			local buf_id = args.data.buf_id
			vim.keymap.set("n", "g.", toggle_dotfiles, { buffer = buf_id })
		end,
	})

	local set_cwd = function()
		local path = (MiniFiles.get_fs_entry() or {}).path
		if path == nil then
			return vim.notify("Cursor is not on valid entry")
		end
		local dir = vim.fs.dirname(path)
		local target_win = files.get_explorer_state().target_window
		if target_win and vim.api.nvim_win_is_valid(target_win) then
			vim.api.nvim_win_call(target_win, function()
				vim.cmd.bcd(vim.fn.fnameescape(dir))
			end)
			vim.notify("Buffer CWD: " .. dir)
		else
			vim.fn.chdir(dir)
		end
	end

	local yank_path = function()
		local path = (MiniFiles.get_fs_entry() or {}).path
		if path == nil then
			return vim.notify("Cursor is not on valid entry")
		end
		vim.fn.setreg(vim.v.register, path)
	end

	local ui_open = function()
		vim.ui.open(MiniFiles.get_fs_entry().path)
	end

	vim.api.nvim_create_autocmd("User", {
		pattern = "MiniFilesBufferCreate",
		callback = function(args)
			local b = args.data.buf_id
			vim.keymap.set("n", "g~", set_cwd, { buffer = b, desc = "Set buffer cwd (:bcd)" })
			vim.keymap.set("n", "gX", ui_open, { buffer = b, desc = "OS open" })
			vim.keymap.set("n", "gy", yank_path, { buffer = b, desc = "Yank path" })
		end,
	})

	local set_mark = function(id, path, desc)
		files.set_bookmark(id, path, { desc = desc })
	end
	vim.api.nvim_create_autocmd("User", {
		pattern = "MiniFilesExplorerOpen",
		callback = function()
			set_mark("w", vim.fn.getcwd, "Working directory")
		end,
	})
end)

later(function()
	require("mini.bufremove").setup()

	vim.keymap.set("n", "<C-q>", "<Cmd>lua MiniBufremove.delete()<CR>", {
		desc = "close current buffer",
	})
end)

later(function()
	add({ "https://github.com/tiagovla/scope.nvim" })
	require("scope").setup()
end)

