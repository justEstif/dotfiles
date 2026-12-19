-- Loads before first render; its boot-order position matters (hence its own file).
-- `miniblue` ships with mini.nvim (base16: bg #112641, fg #e2e98f) and is the
-- palette everywhere else too: Omarchy theme on Linux, ghostty + herdr-app
-- themes on macOS. Same colorscheme on both machines; no theme plugin needed.
-- The colors file picks dark/light from 'background', which the TUI flips when
-- the terminal bg changes (OSC 11).
vim.cmd.colorscheme("miniblue")
