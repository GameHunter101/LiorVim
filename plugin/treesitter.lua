vim.async.run(function ()
    vim.pack.add({
        {
            src = "https://github.com/nvim-treesitter/nvim-treesitter",
            version = "main"
        }
    })
    require("nvim-treesitter").install({
        "rust",
        "c",
        "cpp",
        "diff",
        "disassembly",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "python",
        "typescript",
        "wgsl",
        "jsx",
        "tsx",
        "vimdoc",
        "typst"
    })
end)
