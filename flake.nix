{
    description = "My Custom System Environment Flake";

    inputs = {
          nixpkgs.url   = "github:nixos/nixpkgs/nixos-unstable";
      
          flake-parts.url = "github:hercules-ci/flake-parts";
          import-tree.url = "github:vic/import-tree";
          wrappers.url = "github:BirdeeHub/nix-wrapper-modules";          

          agenix.url = "github:ryantm/agenix";
    }; 
    outputs ={
        wrappers,
        ...
    }@inputs: 
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
        imports = [ 
            wrappers.flakeModules.wrappers
            (inputs.import-tree.filterNot (inputs.nixpkgs.lib.hasInfix "secrets") ./nixos)
            (inputs.import-tree ./wrapped) 
        ];
    };
}
