vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.linebreak = true
opt.showbreak = "+++"
opt.textwidth = 100
opt.showmatch = true
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.autoindent = true
opt.smartindent = true
opt.smarttab = true
opt.shiftwidth = 4
opt.softtabstop = 4
opt.ruler = true
opt.undofile = true
opt.undolevels = 1000
opt.undoreload = 10000
opt.backspace = { "indent", "eol", "start" }
opt.termguicolors = true

opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.splitright = true
opt.splitbelow = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.cursorline = true
opt.confirm = true

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight on yank",
  callback = function()
    (vim.hl or vim.highlight).on_yank()
  end,
})
