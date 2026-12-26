return {
    "blink.cmp",
    lazy = false,
    after = function ()
        require("blink.cmp").setup({
            fuzzy  = { implementation = "prefer_rust_with_warning" };
            sources= {
                default = {"lsp", "path", "buffer"},
            },
            completion = {
                documentation = {auto_show = true, window = {border = 'single'}}
            },
            signature = { enabled= true },
            keymap = { preset = "super-tab"}
        })
    end
}
