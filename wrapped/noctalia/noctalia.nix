{
    self,
    nixpkgs,
    wrappers,
    ...
}: { 
    systems = nixpkgs.lib.platforms.all;
    imports = [wrappers.flakeModules.wrappers];
    
    flake.wrappers.default = {wlib, ...}: {
        imports = [wlib.wrapperModules.noctalia-shell]; 
        outOfStoreConfig = "./config";
    };
}
