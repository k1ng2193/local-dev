vim.g.mapleader = " "

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.cmd([[
  autocmd FileType python let g:pyindent_open_paren = "shiftwidth()"
]])
vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

vim.opt.clipboard = "unnamed,unnamedplus"

vim.opt.cursorline = true

vim.opt.updatetime = 300

vim.opt.colorcolumn = "120"

vim.opt.backspace = "indent,eol,start"

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.winborder = "rounded"

-- Claude related opts
vim.opt.autoread = true -- reload unmodified buffers changed outside nvim
vim.opt.hidden = true -- keep unsaved buffers around while diffs open
-- vim.opt.diffopt:append({ "vertical", "algorithm:histogram", "linematch:60" })
