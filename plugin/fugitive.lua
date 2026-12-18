vim.async.run(function ()
    vim.pack.add({"https://github.com/tpope/vim-fugitive"})

    vim.keymap.set("n", "<leader>gs", "<CMD>G<CR>")
end)
