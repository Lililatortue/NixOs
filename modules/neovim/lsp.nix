{ wrapperModules, ... }: {

    wrappers._neovim-lua = { pkgs, wlib, ... }: {
        imports = [wlib.wrapperModules.neovim];
        
        runtimePkgs = [
            pkgs.lua-language-server
        ];

        specs.lua = {
            data = [
                pkgs.vimPlugins.nvim-lspconfig
                pkgs.vimPlugins.blink-cmp
            ];
            config = ''vim.lsp.enable("lua_ls")'';
        };
    }; 

#        specs.nix = {
#            enable = true;
#
#            lazy = true;
#            runtimePkgs = [
#                pkgs.nixd
#                pkgs.alejandra
#            ];
#
#            data = [pkgs.vimPlugins.nvim-lspconfig];
#            config ='' vim.lsp.config("nixd", {
#                         cmd = { "nixd" },settings = {nixd = {
#                             nixpkgs = {
#                                 expr = "import <nixpkgs> { }",
#                             },
#                             formatting = {
#                                 command = { "alejandra" },
#                             },
#                         },},
#                     })
#                     vim.lsp.enable("nixd")
#            '';
#        };   
#        specs.ts = {
#            enable = false;
#
#            lazy = true;
#            runtimePkgs = [ pkgs.typescript-language-server ];
#
#            data = [ pkgs.vimPlugins.nvim-lspconfig ];
#            config = ''vim.lsp.enable("ts_ls")'';
#        };
#
#        specs.rust = {
#            enable = true;
#
#            lazy = true;
#            runtimePkgs = [ pkgs.rust-analyzer ];
#            data = [ pkgs.vimPlugins.nvim-lspconfig ];
#            config = ''vim.lsp.enable("rust_analyzer")'';
#        };
#
        #specs.java = {
        #    enable = lib.mkDefault false;

        #    lazy = true;
        #    runtimePkgs = [ pkgs.jdt-language-server ];
        #    data = [ pkgs.vimPlugins.nvim-lspconfig ];
        #    config = ''vim.lsp.enable("jdt")'';
        #};
}
