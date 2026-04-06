local opt = vim.opt

-- General
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.swapfile = false
opt.shortmess:append("sI")
opt.fillchars:append({ eob = " " })
opt.signcolumn = "yes"
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.termguicolors = true
opt.smartindent = true
opt.autoindent = true
opt.number = true
opt.numberwidth = 4
opt.relativenumber = false
opt.incsearch = true
opt.hlsearch = false
opt.cursorline = true
opt.splitbelow = true
opt.splitright = true
opt.hidden = true
opt.scrolloff = 8
opt.undofile = true
opt.ignorecase = true
opt.smartcase = true
opt.updatetime = 250
opt.completeopt = "menuone,noselect"

vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
