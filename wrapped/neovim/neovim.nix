{
    self,
    wrappers,
    ...
}: {
    imports = [ 
        wrappers.flakeModules.wrappers 
        ./lsp.nix
    ];
    
    #-----------------------
    # wrapper modules
    #-----------------------    
    flake.wrappers.neovim-main = {pkgs, config, lib, wlib, ...}: {
        # properties of this config:
        # allows dynamic config for quick testing             
        imports = [wlib.wrapperModules.neovim];
        
        #-----------------------
        # option
        #-----------------------    
        options = {
            makeDynamic = lib.mkOption {
                type = lib.types.bool;    
                default = false;
            };
        };
    
        config = {
            settings.config_directory = 
                if config.makeDynamic 
                then lib.generators.mkLuaInline "vim.uv.os_homedir() .. '/.config/nvim'" 
                else ./.;
    
            specs.init = {
                before = ["INIT_MAIN"];
                config = ''require("init")'';
                data = null;
            };
    
            specs.plugins = {
                after = ["init"];
                before= ["INIT_MAIN"];
                data = [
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
                    pkgs.vimPlugins.monokai-pro-nvim
                    pkgs.vimPlugins.nvim-web-devicons
                    pkgs.vimPlugins.nvim-cokeline
                ];
            };
            
            #
            specs.lazy = [
                pkgs.vimPlugins.lazydev-nvim         
                pkgs.vimPlugins.nvim-autopairs
                pkgs.vimPlugins.vim-fugitive
                pkgs.vimPlugins.trouble-nvim
                pkgs.vimPlugins.toggleterm-nvim
            ];
        };
    };
        
    # final
    flake.wrappers.default = {wlib, ...}: {
        imports = [
            wlib.wrapperModules.neovim
            self.wrapperModules.neovim-full
            self.wrapperModules.neovim-main
        ];
    };
    
    flake.wrappers.dev = {wlib, ...}: {
        imports = [
            wlib.wrapperModules.neovim
            self.wrapperModules.neovim-full
            self.wrapperModules.neovim-main
        ];
        makeDynamic = true;
    };
}
