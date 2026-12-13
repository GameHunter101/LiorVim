vim.async.run(function()
    -- Retrieved from: https://www.reddit.com/r/neovim/comments/1mglgn4/simple_native_autocompletion_with_autocomplete/
    vim.o.complete = ".,o" -- use buffer and omnifunc
    vim.o.completeopt = "fuzzy,menuone,noselect,popup" -- add 'popup' for docs (sometimes)
    vim.o.autocomplete = true
    vim.o.pumheight = 7

    vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
            vim.lsp.completion.enable(true, ev.data.client_id, ev.buf, {
                -- Optional formating of items
                convert = function(item)
                    -- Remove leading misc chars for abbr name,
                    -- and cap field to 25 chars
                    --local abbr = item.label
                    --abbr = abbr:match("[%w_.]+.*") or abbr
                    --abbr = #abbr > 25 and abbr:sub(1, 24) .. "…" or abbr
                    --
                    -- Remove return value
                    --local menu = ""

                    -- Only show abbr name, remove leading misc chars (bullets etc.),
                    -- and cap field to 15 chars
                    local abbr = item.label
                    abbr = abbr:gsub("%b()", ""):gsub("%b{}", "")
                    abbr = abbr:match("[%w_.]+.*") or abbr
                    abbr = #abbr > 15 and abbr:sub(1, 14) .. "…" or abbr

                    -- Cap return value field to 15 chars
                    local menu = item.detail or ""
                    menu = #menu > 15 and menu:sub(1, 14) .. "…" or menu

                    return { abbr = abbr, menu = menu }
                end,
            })
        end,
    })

    -- Retrieved from: https://github.com/neovim/neovim/issues/38248#issuecomment-4038192073

    -- Add a rounded border to all LSP floating windows (hover, signature help)
    local orig_open_floating_preview = vim.lsp.util.open_floating_preview
    ---@diagnostic disable-next-line: duplicate-set-field
    vim.lsp.util.open_floating_preview = function(contents, syntax, opts, ...)
        opts = opts or {}
        opts.border = opts.border or "rounded"
        return orig_open_floating_preview(contents, syntax, opts, ...)
    end

    local function set_popup_border(winid)
        if winid and winid >= 0 and vim.api.nvim_win_is_valid(winid) then
            pcall(vim.api.nvim_win_set_config, winid, { border = "rounded" })
        end
    end

    -- Case 1: item already has `info` — popup is created by C code before CompleteChanged
    -- Lua callbacks fire; grab preview_winid after yielding to the event loop.
    vim.api.nvim_create_autocmd("CompleteChanged", {
        group = vim.api.nvim_create_augroup("CompletionPopupBorder", { clear = true }),
        callback = function()
            vim.schedule(function()
                local info = vim.fn.complete_info({ "selected" })
                set_popup_border(info.preview_winid)
            end)
        end,
    })

    -- Case 2: async LSP completionItem/resolve — popup is created via nvim__complete_set
    -- after a network round-trip, long after CompleteChanged has already fired.
    if vim.api.nvim__complete_set then
        local orig = vim.api.nvim__complete_set
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.api.nvim__complete_set = function(index, opts)
            local windata = orig(index, opts)
            set_popup_border(windata and windata.winid)
            return windata
        end
    end
end)
