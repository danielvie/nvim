vim.g.mapleader = ","
vim.g.maplocalleader = " "

local opt = vim.opt
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.ignorecase = true
opt.smartcase = true
opt.spell = true
opt.spelllang = "en_us"

if not vim.g.vscode then
  opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
  opt.confirm = true
  opt.cursorline = true
  opt.foldlevel = 99
  opt.foldmethod = "indent"
  opt.foldtext = ""
  opt.scrolloff = 4
  opt.splitbelow = true
  opt.splitright = true
  opt.undofile = true
  opt.wrap = false
end
