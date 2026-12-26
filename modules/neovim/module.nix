{ inputs, pkgs, ... }: let 
    # general-config
    # ---------------
    neovim-config = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];

        config.settings.config_directory = ./.;

        config.specs.init = {
            before = ["MAIN_INIT"];
            config = "require('init')";
            data = null;
        };
    
        config.specs.eagerPlugins = {
            after = ["init"];
            before = ["MAIN_INIT"];
            data = with pkgs.vimPlugins; [
                lz-n
                plenary-nvim
                nvim-lspconfig
                nvim-treesitter.withAllGrammars

                blink-cmp
                nvim-tree-lua
                nvim-web-devicons
                gruvbox-nvim
            ];
        };

        config.specs.lazyPlugins = {
            lazy = true;
            data = with pkgs.vimPlugins; [
                fzf-lua
                lazydev-nvim
                vim-fugitive    
                nvim-autopairs
                nvim-cokeline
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
            config = ''vim.lsp.enable("nixd")'';
        };
    };


    lsp-lua = { wlib, pkgs,  ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [ pkgs.lua-language-server ];

        specs.lua = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = ''vim.lsp.enable("lua_ls")'';
        };

    };


    lsp-ts = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [pkgs.typescript-language-server];

        specs.ts = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = ''vim.lsp.enable("ts_ls")'';
        };

    };

    lsp-rust = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [pkgs.rust-analyzer];

        specs.rust = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = ''vim.lsp.enable("rust_analyzer")'';
        };

    };

    lsp-java = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [ pkgs.jdt-language-server ];

        specs.java = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = ''vim.lsp.enable("jdtls")'';
        };

    };

    lsp-python = { wlib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];
        
        runtimePkgs = [ ];

        specs.python = {
            data = [ pkgs.vimPlugins.nvim-lspconfig ];
            config = '''';
        }; 
    };

    shaders = { wlib, pkgs, ... }: {
        runtimePkgs = [ 
            pkgs.glsl_analyzer 
            pkgs.glslang
            pkgs.glslviewer
        ];
        
        specs.glsl = {
            data = [ 
                pkgs.vimPlugins.nvim-lspconfig
            ];
            config = ''vim.lsp.enable("glsl_analyzer")'';
        };
    };

in { 
    # package
    # ---------------
    neovim-laptop = inputs.wrappers.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [
            neovim-config
            lsp-nix
            lsp-lua
            lsp-ts
            lsp-rust
            lsp-java
            shaders
        ];
    };

    neovim-server = inputs.wrappers.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [
            neovim-config
            lsp-nix
            lsp-lua
            lsp-python
        ];
    };
}
