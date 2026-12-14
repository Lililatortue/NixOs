# idea:
# I have multiple host, depending on host, I want to package neovim in specific ways
# So laptop would have: nix, lua, rust, java lsps
# while my minipc would need: nix, lua, python
#
# overall objective
#
# neovim-server -> neovim-config + lsp-nix, lsp-lua, lsp-rust, lsp-java
#                         |            |        |
#                       same         same     same
#                        |            |        |
# neovim-laptop -> neovim-config + lsp-nix, lsp-lua, lsp-python, lsp-yaml
#

{ inputs, wlib, pkgs, ... }: let 
    # general-config
    # ---------------
    neovim-config = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];

        config.config_directory = ./.;
    
        config.specs.eagerPlugins = {
            data = with pkgs.vimPlugins; [
                lz-n
                plenary-nvim
                nvim-lspconfig
                nvim-treesitter.withAllGrammars

                blink-cmp
                nvim-tree-lua
                nvim-web-devicons
            ];
        };

        config.specs.lazyPlugins = {
            lazy = true;
            data = with pkgs.vimPlugins; [
                fzf-lua
                lazydev-nvim
                fugitive    
                todo-nvim
                nvim-autopairs
                cokeline
            ];
        };
    };

    # lsp's
    # ---------------

    lsp-nix = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [ pkgs.nixd pkgs.alejandra ];

        specs.nix = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        };
    };


    lsp-lua = { wlib, pkgs,  ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [ pkgs.lua-language-server ];

        specs.lua = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        };

    };


    lsp-ts = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [];

        specs.ts = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        };

    };

    lsp-rust = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [];

        specs.rust = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        };

    };

    lsp-java = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [];

        specs.java = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        };

    };

    lsp-python = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [];

        specs.python = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        }; 
    };

in { 
    # package
    # ---------------
    neovim-laptop = inputs.wrappers.wrappers.neovim.wrap {
        inherit wlib pkgs;
        imports = [
            neovim-config
            lsp-nix
            lsp-ts
            lsp-lua
            lsp-rust
            lsp-java
        ];
    };

    neovim-server = inputs.wrappers.wrappers.neovim.wrap {
        inherit wlib pkgs;
        imports = [
            neovim-config
            lsp-nix
            lsp-lua
            lsp-python
        ];
    };
}
