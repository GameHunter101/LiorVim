require("lazyload").on_vim_enter(function ()
    vim.pack.add({ "https://github.com/hat0uma/csvview.nvim" })

    require("csvview").setup({})
end)
