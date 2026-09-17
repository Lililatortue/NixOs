{ 
    self,
    ...
}: {
    flake.wrapper-modules.ghostty = { 
        wlib, 
        config,
        ... 
    }: {
        imports = [wlib.wrapperModules.ghostty];
        
        config = {
            settings = {
                font-size = 14;
                theme = "Ghostty Default Style Dark"; 
            };
        }; 
    };
}
