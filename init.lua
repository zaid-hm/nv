-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.opt.runtimepath:prepend("~/.local/share/nvim/lazy/nvim-treesitter")
vim.g.lazyvim_lsp_inlay_hints = false
