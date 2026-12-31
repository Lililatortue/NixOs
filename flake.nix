{
    description = "My Custom System Environment Flake";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";           
        sops-nix.url= "github:Mic92/sops-nix";
        wrappers.url= "github:nix-community/nix-wrapper-modules";
    }; 

    outputs= { self, nixpkgs, wrappers, ... }@inputs:
    let
        pkgs = nixpkgs.legacyPackages."x86_64-linux";

        com.example = import ./lib/namespaces.nix {
            inherit inputs pkgs;
            lib = nixpkgs.lib;
            root = ./pkgs;  
        };

    in {

        # thinkpad t14
        # ---------------
        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {            
            system = "x86_64-linux";
            specialArgs = { inherit self inputs com; };

            modules = [
                { nixpkgs.config.allowUnfree = true; }
                ./host/lenovo/configuration.nix
                inputs.sops-nix.nixosModules.sops
            ];
        };


        # minipc
        # ---------------
        nixosConfiguration.minipc = nixpkgs.lib.nixosSystem {
            system = "x86-64_linux";
            specialArgs = { inherit self inputs; };

            modules = [
                { nixpkgs.config.allowUnfree = true; }
                ./host/minipc/configuration.nix 
                inputs.sops-nix.nixosModules.sops 
            ];
        };

        # macmini
        # ---------------
        nixosConfiguration.macmini = nixpkgs.lib.nixosSystem {
            system = "aarch64-darwin";
            specialArgs = { inherit self inputs; };

            modules= [
                ./host/macmini/configuration.nix 
                inputs.sops-nix.nixosModules.sops 
            ];
        };
    };
}
