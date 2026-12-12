return {
    "todo-comments.nvim",
    lazy = false;
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
        -- Open all TODO comments in Trouble
        {
            "<leader>tq",
            "<cmd>Trouble todo toggle<cr>",
            desc = "Todo Trouble",
        },

        -- Jump directly between TODO comments in your code
        {
            "]t",
            function()
                require("todo-comments").jump_next()
            end,
            desc = "Next TODO comment",
        },
        {
            "[t",
            function()
                require("todo-comments").jump_prev()
            end,
            desc = "Previous TODO comment",
        },
    },
    after = function ()
        require("todo-comments").setup({})
    end
}
