syntax on

let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

set termguicolors
set expandtab
set smartindent
set number
set numberwidth=4
set relativenumber
set incsearch
set nohlsearch
set splitbelow
set splitright
set hidden
set scrolloff=8
set undofile
set mouse=a
set ignorecase
set smartcase

call plug#begin('~/.config/nvm/plugins/plug')
" Catpuccin theme
Plug 'catppuccin/nvim', { 'as': 'catppuccin' }
" Telescope requires plenary to function
Plug 'nvim-lua/plenary.nvim'
" The main Telescope plugin
Plug 'nvim-telescope/telescope.nvim'
" An optional plugin recommended by Telescope docs
Plug 'nvim-telescope/telescope-fzf-native.nvim', {'do': 'make' }
" Lightline
Plug 'itchyny/lightline.vim'
" vim-fugitive
Plug 'tpope/vim-fugitive'
" gitsigns
Plug 'lewis6991/gitsigns.nvim'
" nvim-tree icon
Plug 'nvim-tree/nvim-web-devicons' " optional
" nvim-tree
Plug 'nvim-tree/nvim-tree.lua'
"lspconfig
Plug 'neovim/nvim-lspconfig'
call plug#end()

colorscheme catppuccin-mocha
set background=dark

lua require('dmurtari')
