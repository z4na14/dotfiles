-- Colorscheme, then clear the editor background so the terminal shows through.
vim.opt.termguicolors = true
vim.cmd.colorscheme("catppuccin")

vim.cmd([[
  highlight Normal guibg=none
  highlight NonText guibg=none
  highlight Normal ctermbg=none
  highlight NonText ctermbg=none
]])
