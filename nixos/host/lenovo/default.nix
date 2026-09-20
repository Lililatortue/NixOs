{ 
    self, 
    inputs,
    withSystem, 
    ... 
}: {
    flake.nixosConfigurations.lenovo = withSystem "x86_64-linux" ({...}: 
    inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit self inputs; };
        modules = [
            inputs.agenix.nixosModules.default
            ({...}: {
                nixpkgs.config.allowUnfree = true;
                imports = [self.nixosModules.lenovoConfiguration]; 
            })
        ];
    });

}
