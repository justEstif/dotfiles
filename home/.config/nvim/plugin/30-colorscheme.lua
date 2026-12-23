-- Loads before first render; its boot-order position matters (hence its own file).
-- Catppuccin Mocha (bg #1e1e2e, fg #cdd6f4, accent #89b4fa): the palette
-- everywhere else too: Omarchy theme on Linux, ghostty + herdr-app on macOS.
-- Same colorscheme on both machines.
local add = vim.pack.add
add({ "https://github.com/catppuccin/nvim" })
require("catppuccin").setup({
  flavour = "mocha",
  term_colors = true,
})
vim.cmd.colorscheme("catppuccin")
