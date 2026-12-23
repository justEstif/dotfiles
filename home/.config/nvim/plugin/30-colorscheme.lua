-- Loads before first render; its boot-order position matters (hence its own file).
--
-- Follows the Omarchy theme: `omarchy theme set X` switches the terminal and
-- nvim together, with the theme's own official plugin (catppuccin/nvim,
-- folke/tokyonight.nvim, ...). Omarchy ships each theme's nvim integration as
-- a lazy.nvim spec at ~/.local/state/omarchy/current/theme/neovim.lua; this
-- config uses vim.pack, so the spec is applied by hand below.
--
-- Fallback (no Omarchy on this machine, e.g. macOS, or a theme without a
-- neovim.lua): Catppuccin Mocha, which matches the ghostty + herdr-app palette.

local add = vim.pack.add

local function catppuccin()
	add({ "https://github.com/catppuccin/nvim" })
	require("catppuccin").setup({
		flavour = "mocha",
		term_colors = true,
	})
	vim.cmd.colorscheme("catppuccin")
end

local theme_dir = vim.env.OMARCHY_THEME_DIR -- override for testing a theme
	or vim.fn.expand("~/.local/state/omarchy/current/theme")
local specfile = theme_dir .. "/neovim.lua"
if vim.fn.filereadable(specfile) == 0 then
	catppuccin()
	return
end

local ok, spec = pcall(dofile, specfile)
if not ok or type(spec) ~= "table" then
	vim.notify("30-colorscheme: cannot read " .. specfile .. ", using catppuccin", vim.log.levels.WARN)
	catppuccin()
	return
end

-- lazy.nvim's plugin `name` defaults to the repo's last path segment.
local function module_name(repo, name)
	return (name or repo:match("[^/]+$")):gsub("%.nvim$", "")
end

-- Local preferences layered over a theme's spec. Omarchy makes catppuccin fully
-- transparent, floats included; with 'winblend' = 10 (mini.basics) a float over
-- code reads as see-through. Opaque floats instead. The editor background
-- stays the terminal's: catppuccin's bg and ghostty's are both #1e1e2e.
local overrides = {
	["catppuccin/nvim"] = { transparent_background = false, float = { transparent = false }, term_colors = true },
}

local colorscheme
for _, plugin in ipairs(spec) do
	local repo = plugin[1]
	if repo == "LazyVim/LazyVim" then
		-- LazyVim only carries the choice here; nothing to install.
		colorscheme = plugin.opts and plugin.opts.colorscheme or colorscheme
	elseif repo then
		local deps = {}
		for _, dep in ipairs(plugin.dependencies or {}) do
			deps[#deps + 1] = { src = "https://github.com/" .. (type(dep) == "table" and dep[1] or dep) }
		end
		deps[#deps + 1] = { src = "https://github.com/" .. repo, name = plugin.name }
		add(deps)

	local setup_ok, err = pcall(function()
			if plugin.opts then
				require(module_name(repo, plugin.name)).setup(vim.tbl_deep_extend("force", plugin.opts, overrides[repo] or {}))
			elseif overrides[repo] then
				require(module_name(repo, plugin.name)).setup(overrides[repo])
			end
			if type(plugin.config) == "function" then
				plugin.config(plugin, plugin.opts or {})
			end
		end)
		if not setup_ok then
			vim.notify("30-colorscheme: " .. repo .. " setup failed: " .. err, vim.log.levels.WARN)
		end
		colorscheme = colorscheme or module_name(repo, plugin.name)
	end
end
vim.cmd.colorscheme(colorscheme or "catppuccin")
