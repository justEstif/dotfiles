-- Per-project, per-branch shada scoping. Runs at source time (~18ms),
-- before shada is read (~90ms), so file marks A-Z are isolated per workspace.
local function get_git_branch()
	local branch = vim.fn.system("git rev-parse --abbrev-ref HEAD")
	if vim.v.shell_error ~= 0 then
		return nil
	end
	return vim.trim(branch)
end

local workspace_path = vim.fn.getcwd()
local git_branch = get_git_branch()
local marks_dir = vim.fn.stdpath("data") .. "/marks"
vim.fs.mkdir(marks_dir, { parents = true })

local identity = git_branch and (workspace_path .. ":" .. git_branch) or workspace_path
vim.opt.shadafile = marks_dir .. "/" .. vim.fs.slug(identity) .. ".shada"
vim.opt.shada:append("f1")

local mark_signs_ns = vim.api.nvim_create_namespace("project_marks_signs")

local function refresh_mark_signs(bufnr)
	bufnr = bufnr or vim.api.nvim_get_current_buf()
	if not vim.api.nvim_buf_is_valid(bufnr) then
		return
	end
	vim.api.nvim_buf_clear_namespace(bufnr, mark_signs_ns, 0, -1)

	for _, item in ipairs(vim.fn.getmarklist()) do
		local mark = item.mark:match("^'([A-Z])$")
		if mark and item.pos[1] == bufnr and item.pos[2] > 0 then
			vim.api.nvim_buf_set_extmark(bufnr, mark_signs_ns, item.pos[2] - 1, 0, {
				sign_text = mark,
				sign_hl_group = "DiagnosticHint",
				priority = 20,
			})
		end
	end
end

local function refresh_visible_mark_signs()
	local seen = {}
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		if not seen[buf] then
			seen[buf] = true
			refresh_mark_signs(buf)
		end
	end
end

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	callback = function(args)
		refresh_mark_signs(args.buf)
	end,
})

-- 0.13: MarkSet fires on mark set, move, and :delmarks (line == 0).
vim.api.nvim_create_autocmd("MarkSet", {
	pattern = "[A-Z]",
	callback = refresh_visible_mark_signs,
})

-- Auto-allocate next free A-Z mark; Harpoon-style, no letter-picking.
local function next_mark()
	for i = 65, 90 do
		local mark = string.char(i)
		if vim.api.nvim_get_mark(mark, {})[1] == 0 then
			return mark
		end
	end
end

local function release(mark)
	if mark:match("^[A-Z]$") then
		vim.cmd("delmarks " .. mark)
		vim.cmd("wshada!")
	end
end

local function set_mark()
	local mark = next_mark()
	if not mark then
		vim.notify("No available marks!", vim.log.levels.WARN)
		return
	end
	local pos = vim.api.nvim_win_get_cursor(0)
	vim.api.nvim_buf_set_mark(0, mark, pos[1], pos[2], {})
	vim.cmd("wshada!")
	vim.notify(string.format("Mark '%s' set", mark))
end

local function remove_line_mark()
	local bufnr = vim.api.nvim_get_current_buf()
	local line = vim.api.nvim_win_get_cursor(0)[1]
	for i = 65, 90 do
		local mark = string.char(i)
		local pos = vim.api.nvim_get_mark(mark, {})
		if pos[1] == line and pos[3] == bufnr then
			release(mark)
			vim.notify(string.format("Mark '%s' removed", mark))
			return
		end
	end
	vim.notify("No mark found on current line", vim.log.levels.WARN)
end

local function clear_all()
	vim.cmd("delmarks A-Z")
	vim.cmd("wshada!")
	vim.notify("All marks cleared")
end

vim.api.nvim_create_user_command("Mark", set_mark, {})
vim.api.nvim_create_user_command("MarkRemove", remove_line_mark, {})
vim.api.nvim_create_user_command("MarkClearAll", clear_all, {})

local function list_marks()
	require("mini.extra").pickers.marks()
end

vim.keymap.set("n", "mm", set_mark, { desc = "Set project mark" })
vim.keymap.set("n", "ml", list_marks, { desc = "List project marks" })
vim.keymap.set("n", "mM", remove_line_mark, { desc = "Remove mark on current line" })
vim.keymap.set("n", "mC", clear_all, { desc = "Clear all project marks" })
