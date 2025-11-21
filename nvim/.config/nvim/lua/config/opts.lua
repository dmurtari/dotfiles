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
opt.relativenumber = true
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

local group = vim.api.nvim_create_augroup("PersistenceSession", { clear = true })
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceSavePre",
	callback = function()
		vim.cmd("Neotree close")
	end,
})
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceLoadPre",
	callback = function()
		vim.cmd("Neotree close")
	end,
})
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceLoadPost",
	callback = function()
		vim.cmd("Neotree")
	end,
})
