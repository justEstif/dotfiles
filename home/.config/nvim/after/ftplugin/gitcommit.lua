vim.opt_local.spell = true
vim.opt_local.wrap = true
vim.wo[0][0].foldmethod = "expr"
vim.wo[0][0].foldexpr = require("mini.git").diff_foldexpr
