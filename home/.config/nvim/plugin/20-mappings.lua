-- Disable the default 'K' vim.keymap.set
vim.keymap.set("n", "K", "<nop>")

vim.keymap.set("v", "p", [["_dP]], { desc = "Keep the yanked text when pasting in visual  mode" })

-- use 'cl' instead of 's'
vim.keymap.set("n", [[s]], [[<Nop>]])
vim.keymap.set("x", [[s]], [[<Nop>]])

-- mini.basics binds <C-l> to <C-w>l (and <C-c> to stop/clear/redraw), so <Esc>
-- clears hlsearch + 0.13 multicursors.
vim.keymap.set("n", "<Esc>", function()
	vim.cmd.nohlsearch()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear search highlight and multicursors" })

-- Leader mappings ============================================================
_G.Config.leader_group_clues = {
	{ mode = "n", keys = "<Leader>a", desc = "+Agent" },
	{ mode = "x", keys = "<Leader>a", desc = "+Agent" },
	{ mode = "v", keys = "<Leader>a", desc = "+Agent" },
	{ mode = "n", keys = "<Leader>f", desc = "+Files" },
	{ mode = "n", keys = "<Leader>l", desc = "+Lsp" },
	{ mode = "n", keys = "<Leader>p", desc = "+Packages" },
	{ mode = "n", keys = "<Leader>s", desc = "+Server" },
}

-- Create `<Leader>` mappings
local nmap_leader = function(suffix, rhs, desc, opts)
	opts = opts or {}
	opts.desc = desc
	vim.keymap.set("n", "<Leader>" .. suffix, rhs, opts)
end
local xmap_leader = function(suffix, rhs, desc, opts)
	opts = opts or {}
	opts.desc = desc
	vim.keymap.set("x", "<Leader>" .. suffix, rhs, opts)
end

-- a is for 'agent' (copy context to clipboard)
local copy_context = function(text, loc)
	vim.fn.setreg("+", text)
	vim.notify("Copied " .. loc)
end

nmap_leader("ac", function()
	local loc = vim.fn.expand("%:p") .. ":" .. vim.api.nvim_win_get_cursor(0)[1]
	copy_context(loc, loc)
end, "Copy location")

xmap_leader("ac", function()
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "x", false)
	vim.schedule(function()
		local file = vim.fn.expand("%:p")
		local start_l, end_l = vim.fn.line("'<"), vim.fn.line("'>")
		local lines = vim.api.nvim_buf_get_lines(0, start_l - 1, end_l, false)
		local loc = file .. ":" .. start_l .. (end_l ~= start_l and ("-" .. end_l) or "")
		copy_context(loc .. "\n" .. table.concat(lines, "\n"), loc)
	end)
end, "Copy selection")

-- f is for 'explore' and 'edit'
nmap_leader("fd", "<Cmd>lua MiniFiles.open()<CR>", "Directory (mini.files)")
nmap_leader("ff", "<Cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>", "File directory (mini.files)")
nmap_leader("fh", "<Cmd>Pick help<CR>", "Help")
nmap_leader("f*", "<cmd>Pick grep pattern='<cword>'<cr>", "Grep under cursor")

-- p is for 'packages'
nmap_leader("pu", "<Cmd>packupdate<CR>", "Update plugins (vim.pack)")

-- s is for 'server' (0.13 :connect / :detach!)
nmap_leader("sc", "<Cmd>connect<CR>", "Connect to Nvim server / SSH")
nmap_leader("sd", "<Cmd>detach!<CR>", "Detachable server (keep alive)")

vim.keymap.set("v", "gs", function()
	vim.treesitter.select()
end, { desc = "Treesitter structural select" })
xmap_leader("f*", "<cmd>Pick grep pattern='<cword>'<cr>", "Grep under cursor")

-- l is for 'LSP' (Language Server Protocol)
nmap_leader("la", "<Cmd>lua vim.lsp.buf.code_action()<CR>", "Actions")
nmap_leader("lD", '<Cmd>Pick diagnostic scope="all"<CR>', "Diagnostic workspace")
nmap_leader("lr", "<Cmd>lua vim.lsp.buf.rename()<CR>", "Rename")
nmap_leader("lR", "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<CR>", "References")
nmap_leader("ls", "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'definition' })<CR>", "Source Definition")
nmap_leader("lf", '<Cmd>lua require("conform").format({ lsp_fallback = true })<CR><Cmd>w<CR>', "Format")
xmap_leader("lf", '<Cmd>lua require("conform").format({ lsp_fallback = true })<CR><Cmd>w<CR>', "Format selection")

vim.keymap.set("n", "K", "<Cmd>lua vim.lsp.buf.hover()<CR>", { desc = "Hover" })
