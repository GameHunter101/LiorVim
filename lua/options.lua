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
opt.winborder = "rounded"
opt.pumborder = "rounded"
opt.shell = "powershell.exe"


local disabled_winbar = {
    "alpha",
}

vim.api.nvim_create_autocmd("FileType", {
  pattern = disabled_winbar,
  callback = function()
    vim.opt_local.winbar = " "
  end,
})

vim.api.nvim_create_autocmd({ "TermOpen", "BufWinEnter" }, {
  callback = function(args)
    if vim.bo[args.buf].buftype == "terminal" then
      vim.opt_local.winbar = " "
    end
  end,
})

vim.cmd("packadd nvim.undotree")
vim.cmd("packadd cfilter")
