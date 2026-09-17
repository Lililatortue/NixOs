local LowerPane = {
    win = nil,
    buf = nil,
    height = 8,
}

-- init pane --
function LowerPane.open()
    if LowerPane.win and vim.api.nvim_win_is_valid(LowerPane.win) then
        return LowerPane.win
    end

    vim.cmd("botright ".. LowerPane.height .. "split")
    LowerPane.win = vim.api.nvim_get_current_win()

    if LowerPane.buf and vim.api.nvim_buf_is_valid(LowerPane.buf) then
        vim.api.nvim_win_set_buf(LowerPane.win, LowerPane.buf)
    end

    vim.wo[LowerPane.win].number = false
    vim.wo[LowerPane.win].relativenumber = false


    return LowerPane.win
end


-- visible false --
function LowerPane.close()
    if LowerPane.win and vim.api.nvim_win_is_valid(LowerPane.win) then
        vim.api.nvim_win_close(LowerPane.win, true)
    end
end


-- render buf
function LowerPane.render(buf)
    LowerPane.buf = buf

    if LowerPane.win and vim.api.nvim_win_is_valid(LowerPane.win) then
        if buf and vim.api.nvim_buf_is_valid(buf) then
            vim.api.nvim_win_set_buf(LowerPane.win, buf)
        end
    end
end

return LowerPane
