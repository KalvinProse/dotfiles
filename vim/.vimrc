" theming
set bg=light

" highlights search
set incsearch
set hlsearch
set ignorecase
set smartcase

" turns off swapfile
set noswapfile
" turns off compatibility
set nocompatible

set number
syntax on
set cursorline

" tabs and space formatting
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set fileformat=unix

" CUSTOM CONFIGS
" deletes trailing whitespace
autocmd BufWritePre * %s/\s\+$//e
" deletes empty newlines eof
autocmd BufWritePre * %s#\($\n\)\+\%$##e

" Additional Remaps
inoremap jk <Esc>
inoremap kj <Esc>
