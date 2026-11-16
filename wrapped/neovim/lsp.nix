{self, ...}: {
    # nix lsp wrapper
    flake.wrappers.neovim-nix = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];

        runtimePkgs = [
            pkgs.nixd
            pkgs.alejandra
        ];
        specs.nix = {
             data = [pkgs.vimPlugins.nvim-lspconfig];
             config ='' vim.lsp.config("nixd", {
                            cmd = { "nixd" },settings = {nixd = {
                                nixpkgs = {
                                    expr = "import <nixpkgs> { }",
                                },
                                formatting = {
                                    command = { "alejandra" },
                                },
                            },},
                        })
                        vim.lsp.enable("nixd")
               '';
        };
    };

    # lua lsp wrapper
    flake.wrappers.neovim-lua = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];
    
        runtimePkgs = [pkgs.lua-language-server];
    
        specs.lua-language-server = {
            data = [pkgs.vimPlugins.nvim-lspconfig];
            config = ''vim.lsp.enable("lua_ls")'';
        };
    };
    
    # typescript lsp wrapper
    flake.wrappers.neovim-ts = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];

        runtimePkgs = [pkgs.typescript-language-server];

        specs.typescript-language-server = {
            data = [pkgs.vimPlugins.nvim-lspconfig];
            config = ''vim.lsp.enable("ts_ls")'';
        };
    };

    # go lsp wrapper
    flake.wrappers.neovim-go = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];

        runtimePkgs = [pkgs.gopls];

        specs.gopls = {
            data = [pkgs.vimPlugins.nvim-lspconfig];
            config = ''vim.lsp.enable("gopls")'';
        };
    };

    # rust lsp wrapper
    flake.wrappers.neovim-zig = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];

        runtimePkgs = [pkgs.zls];

        specs.rust-analyzer = {
            data = [pkgs.vimPlugins.nvim-lspconfig];
            config = ''vim.lsp.enable("zls")'';
        };
    };

    # rust lsp wrapper
    flake.wrappers.neovim-rs = {pkgs, wlib, ...}: {
        imports = [wlib.wrapperModules.neovim];

        runtimePkgs = [pkgs.rust-analyzer];

        specs.rust-analyzer = {
            data = [pkgs.vimPlugins.nvim-lspconfig];
            config = ''vim.lsp.enable("rust_analyzer")'';
        };
    };


    flake.wrappers.neovim-full = {...}: {
        imports = [
            self.wrapperModules.neovim-nix
            self.wrapperModules.neovim-lua
            self.wrapperModules.neovim-zig
            self.wrapperModules.neovim-ts
            self.wrapperModules.neovim-go
            self.wrapperModules.neovim-rs
        ];
    };
}
