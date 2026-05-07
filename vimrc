" ========================================
" General
" ========================================
filetype plugin indent on
syntax on
set nocompatible

set noswapfile

set number
set relativenumber
set cursorline
set nowrap

set tabstop=4
set shiftwidth=4
set softtabstop=4
set noexpandtab
set smarttab

set autoindent
set smartindent

set ignorecase
set smartcase
set incsearch
set hlsearch

set mouse=a
set clipboard=unnamedplus

set hidden
set scrolloff=8
set signcolumn=yes

set splitbelow
set splitright

set nobackup
set undofile
set undodir=~/.vim/undodir

set termguicolors
set background=dark

let mapleader = ","

" ========================================
" Plugins
" ========================================
call plug#begin()

" Theme / UI
Plug 'morhetz/gruvbox'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Navigation
Plug 'preservim/nerdtree'
Plug 'preservim/tagbar'

" Search
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Editing
Plug 'tpope/vim-commentary'

" Completion
"Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'neoclide/coc.nvim', {'tag': 'v0.0.82'}
"Plug 'ycm-core/YouCompleteMe'


call plug#end()

" ========================================
" Theme
" ========================================
colorscheme gruvbox
let g:airline_theme = 'gruvbox'

hi Normal guibg=NONE ctermbg=NONE

" ========================================
" NERDTree
" ========================================
let g:NERDTreeDirArrowExpandable = "+"
let g:NERDTreeDirArrowCollapsible = "~"

autocmd BufEnter * if tabpagenr('$') == 1 &&
      \ winnr('$') == 1 &&
      \ exists('b:NERDTree') &&
      \ b:NERDTree.isTabTree() | quit | endif

" ========================================
" FZF / Ripgrep
" ========================================
let $FZF_DEFAULT_OPTS='
  \ --bind=ctrl-j:down
  \ --bind=ctrl-k:up
  \ --bind=ctrl-d:half-page-down
  \ --bind=ctrl-u:half-page-up
  \ '

command! -nargs=* LiveGrep
    \ call fzf#vim#grep(
    \ "rg --column --line-number --no-heading --color=always --smart-case "
    \ . shellescape(<q-args>),
    \ 1,
    \ fzf#vim#with_preview(),
    \ 0)

" ========================================
" Keymaps
" ========================================
nnoremap <leader>ff :Files<CR>
nnoremap <leader>lg :LiveGrep<Space>

"nnoremap <C-f> :NERDTreeFocus<CR>
"nnoremap <C-n> :NERDTree<CR>
"nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-n> :NERDTreeToggle<CR>

nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :nohlsearch<CR>

" Navigation - switch between windows quickly
nnoremap <C-k> <C-w>k
nnoremap <C-j> <C-w>j
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l

" ========================================
" YouCompleteMe
" ========================================
nnoremap <leader>gd :YcmCompleter GoToDefinition<CR>
nnoremap <leader>gr :YcmCompleter GoToReferences<CR>
nnoremap <silent> K :YcmCompleter GetDoc<CR>

" =========================
" Tagbar
" =========================
let g:tagbar_autofocus = 1
let g:tagbar_sort = 0
let g:tagbar_show_linenumbers = 1
let g:tagbar_width = 30
set tags=./tags;,tags;
nnoremap <leader>tb :TagbarToggle<CR>

" ========================================
" Custom Filetypes
" ========================================
augroup act
    autocmd!
    autocmd BufRead,BufNewFile *.act set filetype=act
    autocmd Syntax act source ~/act.vim
augroup END

