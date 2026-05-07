--=========================
--Basics
--=========================

vim.cmd("filetype plugin indent on")
vim.cmd("syntax on")

vim.opt.compatible = false
vim.opt.swapfile = false

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = false
vim.opt.smarttab = true

vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

vim.opt.hidden = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.backup = false

vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.g.mapleader = ","

-- navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<leader>w', ':w!<CR>')
