local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

-- basic
keymap("i", "jk", "<ESC>", opts)

-- move --
keymap("n", "E", "<ESC>", opts)
    -- panels --
keymap("n", "g;l", "<C-w>l", opts)
keymap("n", "g;h", "<C-w>h", opts)
-- keymap("n", ";l", "")

