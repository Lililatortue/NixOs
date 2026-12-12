{ self, wrapperModules, ... }: {
    
    wrappers._neovim-main = { config, wlib, lib, pkgs, ... }: {
        imports = [ wlib.wrapperModules.neovim ];

        config = {
            settings.config_directory = ./.;
        
            specs.init = {
                before = ["MAIN_INIT"];
                config = "require('init')";
                data = null;
            };

            specs.plugins = {
                after = ["init"];
                before = ["MAIN_INIT"];

                data =  [
                    # lsp
                    pkgs.vimPlugins.nvim-treesitter.withAllGrammars
                    pkgs.vimPlugins.nvim-lspconfig
                    pkgs.vimPlugins.blink-cmp
            
                    # navigation
                    pkgs.vimPlugins.nvim-tree-lua
                    pkgs.vimPlugins.todo-comments-nvim
                    pkgs.vimPlugins.colorful-menu-nvim

                    # pkgs.vimPlugins.fzf-lua
            
                    # misc
                    pkgs.vimPlugins.plenary-nvim
                    pkgs.vimPlugins.lz-n
            
                    #style
                    pkgs.vimPlugins.gruvbox-nvim
                    pkgs.vimPlugins.nvim-web-devicons
                    pkgs.vimPlugins.nvim-cokeline
                ];
            };
            
            specs.lazy_plugins ={
                lazy = true;
                data = [
                    pkgs.vimPlugins.lazydev-nvim         
                    pkgs.vimPlugins.nvim-autopairs
                    pkgs.vimPlugins.vim-fugitive
                    pkgs.vimPlugins.trouble-nvim
                    pkgs.vimPlugins.toggleterm-nvim
                ];
            }; 

            runtimePkgs = [
                pkgs.git
                pkgs.ripgrep
            ];
        };
    };

    wrappers.neovim = {wlib, ...}: {
        imports = [
            wlib.wrapperModules.neovim
            wrapperModules._neovim-main
            wrapperModules._neovim-lua
        ];
    };
}
