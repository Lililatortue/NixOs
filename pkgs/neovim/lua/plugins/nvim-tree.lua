return {
    "nvim-tree.lua",
    lazy = false,
    after = function()
        local api = require "nvim-tree.api"

        -- buf local keybinds --
        local function my_on_attach(bufnr)
            local function opts(desc)
                return { desc = "Nvim tree" .. desc, buffer = bufnr, noremap = true, silent = true }
            end

            vim.keymap.set("n", "l", api.node.open.edit, opts("Open file"))
            vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close folder"))
            vim.keymap.set("n", "i", api.fs.create, opts("create a file or folder"))
            vim.keymap.set("n", "c", api.fs.copy.node, opts("copy a file or folder"))
            vim.keymap.set("n", "p", api.fs.paste, opts("paste a file or folder"))
            vim.keymap.set("n", "u", api.fs.rename, opts("update name of a file or folder"))
            vim.keymap.set("n", "d", api.fs.remove, opts("delete file or folder"))
            vim.keymap.set("n", "a", api.filter.dotfiles.toggle, opts(""))

            vim.keymap.set("n", "ff", '<cmd>wincmd p<CR>', opts("Unfocus tree"))
        end

        require("nvim-tree").setup({
            on_attach = my_on_attach,
            view = {
                width = 35,
                side  = "right"
            },
            renderer = {
                icons = {
                    show = {
                        hidden = false,
                    },
                    glyphs = {
                        git = {
                            unstaged  = "x",
                            staged    = "",
                            unmerged  = "󰧾",
                            untracked = "",
                            renamed   = "",
                            deleted   = "",
                            ignored   = "∅"
                        }
                    }
                }
            }
        })

        -- global mapping --
        vim.keymap.set("n", "ff", api.tree.open, { desc = "open and focus on tree" })
        vim.keymap.set("n", "fc", api.tree.close, { desc = "close tree" })
    end
}
