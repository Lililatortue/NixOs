local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set


-- basic
keymap("i", "jk", "<ESC>", opts)

-- move --
keymap("n", "E", "<ESC>", opts)
    -- panels --
keymap("n", "g;l", "<C-w>l", opts)
keymap("n", "g;h", "<C-w>h", opts)


keymap("n", "<A-w>", "<C-w><C-w>", opts)

keymap("n", "z{", "zfi{", opts)
keymap("n", "z(", "zfi(", opts)




keymap("n", "<C-d>", "5<C-d>", opts)
keymap("n", "<C-u>", "5<C-u>", opts)



