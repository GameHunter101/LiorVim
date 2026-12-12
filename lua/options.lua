local g = vim.g
local opt = vim.opt

g.mapleader = " "
g.maplocalleader = " "

opt.smartindent = true
opt.autoindent = true
opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartcase = true
opt.wrap = false
opt.hlsearch = true

opt.termguicolors = true
opt.signcolumn = "yes"
opt.updatetime = 1000
opt.fillchars = {
  eob = " ",
}
opt.laststatus = 3
opt.winbar = "%=%m %f"

vim.cmd("packadd nvim.undotree")
vim.cmd("packadd cfilter")
