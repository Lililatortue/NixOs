return {
    "trouble.nvim",
    cmd = "Trouble",
    keys = {
        {
            "<leader>tt",
            "<cmd>Trouble diagnostics toggle<cr>",
            desc = "Workspace Diagnostics",
        },
        {
            "<leader>tT",
            "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
            desc = "Buffer Diagnostics",
        },
    },
    after = function()
        require("trouble").setup({
                auto_close = true,
                open_no_result = false,
                auto_preview = true,
                focus = true,
                keys = {
                    ["l"] = "jump",
                    ["L"] = "jump_close",
                }
        })
    end,
}
