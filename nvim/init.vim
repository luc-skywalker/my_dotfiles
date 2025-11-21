" =========================
" Basic Neovim Settings
" =========================

set number              " Show line numbers
set relativenumber      " Relative line numbers
set cursorline          " Highlight current line
set tabstop=4           " Tab = 4 spaces
set shiftwidth=4        " Indent = 4 spaces
set expandtab           " Convert tabs to spaces
set autoindent
set smartindent

set wrap                " Wrap long lines
set scrolloff=5         " Keep 5 lines around cursor
set termguicolors       " True color support
set clipboard=unnamedplus
set mouse=a

set ignorecase          " Case-insensitive search
set smartcase
set incsearch
set hlsearch

set splitright
set splitbelow

" =========================
" Keymaps
" =========================
let mapleader="\<Space>"

" Window navigation
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

" Clear search highlight
nnoremap <leader>c :nohlsearch<CR>

" Save & quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" =========================
" Colorscheme
" =========================
syntax on
colorscheme desert

