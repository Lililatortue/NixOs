{
    description = "My Custom System Environment Flake";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";           
        sops-nix.url= "github:Mic92/sops-nix";
        wrapper.url = "github:nix-community/nix-wrapper-modules";
    }; 

    outputs= {self, nixpkgs, wrapper, ... }@inputs: {

        # shared user defaults
        nixosModules.user = import ./modules/user.nix;


        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit self inputs; };
            modules = [
               ./host/lenovo/configuration.nix
                {
                    nixpkgs.config.allowUnfree = true;
                }

                inputs.sops-nix.nixosModules.sops

                # packages
                # ---------------
                (wrapper.lib.getInstallModule {
                    name = "neovim";
                    value = import ./modules/neovim/neovim.nix;
                }) {
                    #wrappers.neovim.specs.ts.enable   = true;
                    #wrappers.neovim.specs.rust.enable = true;
                    #wrappers.neovim.specs.java.enable = true;
                }
            ];
        };


        #nixosConfiguration.minipc = nixpkgs.lib.nixosSystem {
        #    system = "x86-64_linux";
        #    specialArgs = { inherit self inputs; };
        #    modules= [
        #       ./host/minipc/configuration.nix 
        #    ];
        #};


        #nixosConfiguration.macmini = nixpkgs.lib.nixosSystem {
        #    system = "aarch64-darwin";
        #    specialArgs = { inherit self inputs; };
        #    modules= [
        #       ./host/macmini/configuration.nix 
        #    ];
        #};

    };
}
