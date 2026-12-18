vim.async.run(function()
    vim.pack.add({"https://github.com/numToStr/Comment.nvim"})

    require("Comment").setup({
        toggler = {
            line = "<C-S>",
            block = "<C-m>",
        },
        opleader = {
            line = "<C-s>",
            block = "<C-m>"
        },
        mappings = {
            extra = false,
        }
    })

    vim.keymap.del("n", "<CR>")

    local ft = require("Comment.ft")

    ft.set("typst", {"// %s", "/* %s */"})

end)
