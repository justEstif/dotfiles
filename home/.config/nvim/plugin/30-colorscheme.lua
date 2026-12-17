local add = vim.pack.add
local now = Config.now

-- Loads before first render; its boot-order position matters (hence its own file).
-- Palette matches the terminal on both machines: Omarchy Catppuccin on Linux
-- (~/.local/state/omarchy/current/theme), Catppuccin Mocha in ghostty on macOS.
add({ "https://github.com/catppuccin/nvim" })
now(function()
	require("catppuccin").setup({
		transparent_background = true,
		float = { transparent = true },
	})
	local apply = function()
		vim.cmd("colorscheme catppuccin-" .. (vim.o.background == "light" and "latte" or "mocha"))
	end
	apply()
	-- Nvim's TUI queries the terminal bg (OSC 11) and flips 'background'; follow it.
	vim.api.nvim_create_autocmd("OptionSet", { pattern = "background", callback = apply })
end)
