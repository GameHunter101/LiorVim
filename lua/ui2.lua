vim.opt.messagesopt:append("timeout:4000")
require("vim._core.ui2").enable()
--[[local ui2 = require('vim._core.ui2')
local msgs = require('vim._core.ui2.messages')

ui2.enable({
    enable = true,
    targets = "dialog",
})

local function override_msg_win()
    local win = ui2.wins and ui2.wins.msg
    if not (win and vim.api.nvim_win_is_valid(win)) then
        return
    end
    if vim.api.nvim_win_get_config(win).hide then
        return
    end
    pcall(vim.api.nvim_win_set_config, win, {
        relative = 'editor',
        anchor = "SE",
        row = 1,
        col = vim.o.columns - 1,
        border = 'rounded',
        style = 'minimal',
        title = last_title and { { last_title, last_hl } } or nil,
        title_pos = last_title and 'center' or nil,
    })
end

local function override_pager_win()
    local win = ui2.wins and ui2.wins.pager
    if not (win and vim.api.nvim_win_is_valid(win)) then
        return
    end
    if vim.api.nvim_win_get_config(win).hide then
        return
    end
    local height = vim.api.nvim_win_get_height(win)
    pcall(vim.api.nvim_win_set_config, win, {
        anchor = "SE",
        border = 'rounded',
        height = height,
        style = 'minimal',
        title = last_title and { { last_title, last_hl } } or nil,
        title_pos = last_title and 'center' or nil,
    })
end

local function override_dialog_win()
    local win = ui2.wins and ui2.wins.dialog
    if not (win and vim.api.nvim_win_is_valid(win)) then
        return
    end
    if vim.api.nvim_win_get_config(win).hide then
        return
    end
    local height = vim.api.nvim_win_get_height(win)
    pcall(vim.api.nvim_win_set_config, win, {
        anchor = "SE",
        border = 'rounded',
        height = height,
        style = 'minimal',
        title = last_title and { { last_title, last_hl } } or nil,
        title_pos = last_title and 'center' or nil,
    })
end

local orig_set_pos = msgs.set_pos
msgs.set_pos = function(tgt)
    orig_set_pos(tgt)
    if tgt == 'msg' or tgt == nil then
        override_msg_win()
        return
    end

    if tgt == 'pager' then
        override_pager_win()
        return
    end

    if tgt == 'dialog' then
        override_dialog_win()
    end
end]]
